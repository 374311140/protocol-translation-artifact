"""
PML Visitor实现 - 改进版 v5
新增功能：
1. 分离局部变量和全局变量的追踪
2. 识别状态入口处的变量赋值（state_entry_assignments）
3. 简化transition输出，区分trigger和action
4. 非通道类型参数也识别为局部变量
"""

from antlr4 import CommonTokenStream, InputStream
from antlr4.error.ErrorListener import ErrorListener
from PromelaLexer import PromelaLexer
from PromelaParser import PromelaParser
from PromelaVisitor import PromelaVisitor

from ir_model import *
from typing import List, Dict, Optional, Tuple, Set
from dataclasses import dataclass, field
from enum import Enum
import re
import copy


class PMLErrorListener(ErrorListener):
    def __init__(self):
        super().__init__()
        self.errors = []
    
    def syntaxError(self, recognizer, offendingSymbol, line, column, msg, e):
        self.errors.append(f"Line {line}:{column} - {msg}")


class OptionResult(Enum):
    GOTO = "goto"
    BREAK = "break"
    CONTINUE = "continue"
    FALLTHROUGH = "fallthrough"


@dataclass
class ProcessTemplate:
    name:  str
    parameters: List[Tuple[str, str]]
    states: Dict[str, State] = field(default_factory=dict)
    transitions: List[Transition] = field(default_factory=list)
    local_variables: Dict[str, Variable] = field(default_factory=dict)
    initial_state: Optional[str] = None
    state_entry_assignments:  Dict[str, Dict[str, str]] = field(default_factory=dict)


@dataclass
class RunStatement:
    proctype_name: str
    arguments: List[str]


@dataclass
class OptionParseResult:
    result_type: OptionResult
    target_state: Optional[str] = None
    guard: Optional[Expression] = None
    actions: List[Action] = field(default_factory=list)
    intermediate_label: Optional[str] = None
    post_label_actions: List[Action] = field(default_factory=list)
    is_else: bool = False
    choice_group: Optional[str] = None


@dataclass
class SimplifiedTransition: 
    """简化的转换，区分trigger和action"""
    source:  str
    target:  str
    guard: Optional[str]
    triggers: List[Dict]  # receive 操作作为触发器
    actions: List[Dict]   # 赋值操作和 send 操作
    # Exact statement order before normalization.  The older triggers/actions
    # split loses the position of assignments between blocking channel ops.
    operations: List[Dict] = field(default_factory=list)
    is_else: bool = False
    choice_group: Optional[str] = None
    loop_back: bool = False
    prefix_action_count: int = 0
    
    @classmethod
    def from_parsed(cls, source: str, target:  str, guard: Optional[str], 
                    triggers: List[Dict], actions: List[Dict]):
        return cls(source=source, target=target, guard=guard, 
                   triggers=triggers, actions=actions)


class PMLVisitorImpl(PromelaVisitor):
    
    def __init__(self, debug=False):
        super().__init__()
        self.program = ProgramModel()
        self.debug = debug
        # 新增：追踪 init 块中的全局变量初始化
        self.init_assignments: Dict[str, str] = {}  # 变量名 -> 初始值

        self.current_process:  Optional[Process] = None
        self.current_state: Optional[str] = None
        self.collected_labels: List[str] = []
        
        self.process_templates: Dict[str, ProcessTemplate] = {}
        self.run_statements: List[RunStatement] = []
        self.defines: Dict[str, str] = {}
        self.process_instance_count:  Dict[str, int] = {}
        
        self.break_target_stack: List[str] = []
        
        # 追踪状态入口的变量赋值
        self.state_entry_assignments: Dict[str, Dict[str, str]] = {}
        # 追踪局部变量声明
        self.local_var_declarations: Dict[str, str] = {}  # 变量名 -> 类型
        # 追踪哪些变量是参数
        self.parameter_names: Set[str] = set()
        # 追踪哪些参数是通道类型
        self.channel_parameter_names: Set[str] = set()
        self.choice_counter = 0
        self.internal_state_counter = 0

    def _new_choice_group(self) -> str:
        self.choice_counter += 1
        proc = self.current_process.name if self.current_process else "global"
        return f"{proc}_choice_{self.choice_counter}"

    def _new_internal_state(self, kind: str) -> str:
        self.internal_state_counter += 1
        proc = self.current_process.name if self.current_process else "global"
        name = f"__{kind}_{proc}_{self.internal_state_counter}"
        if self.current_process:
            self.current_process.states[name] = State(name=name)
        return name

    @staticmethod
    def _option_is_else(option) -> bool:
        return type(option).__name__ == 'OptionElseContext'

    def _parse_choice_option(self, option, is_do: bool, group: str) -> List[OptionParseResult]:
        results = self._parse_option_sequence(option.sequence(), is_do)
        for result in results:
            # A nested if already owns its own choice group.  Flattening must
            # not overwrite that metadata with the surrounding option group,
            # otherwise every nested `else` becomes an unconditional edge.
            if result.choice_group is None:
                result.is_else = self._option_is_else(option)
                result.choice_group = group
        return results

    def _debug(self, msg):
        if self.debug:
            print(f"[DEBUG] {msg}")

    # ==================== 顶层规则 ====================
    
    def visitSpec(self, ctx: PromelaParser.SpecContext):
        for module in ctx.module():
            self.visit(module)
        self._instantiate_processes()
        return self.program
    
    def visitModule(self, ctx:  PromelaParser.ModuleContext):
        return self.visitChildren(ctx)
    
    # ==================== Define声明 ====================
    
    def visitDefineDecl(self, ctx: PromelaParser.DefineDeclContext):
        if ctx.ID() and ctx.defineBody():
            name = ctx.ID().getText()
            value = ctx.defineBody().getText()
            self.defines[name] = value
            if ctx.defineBody().expr():
                self.program.defines[name] = self._visit_expr(ctx.defineBody().expr())
        return None
    
    # ==================== MType声明 ====================
    
    def visitMtypeDecl(self, ctx: PromelaParser.MtypeDeclContext):
        for child in ctx.children or []:
            if hasattr(child, 'getSymbol'):
                token = child.getSymbol()
                if token.type == PromelaLexer.ID:
                    self.program.mtype_values.append(child.getText())
        return None
    
    # ==================== 通道声明 ====================
    
    def visitChanDecl(self, ctx: PromelaParser.ChanDeclContext):
        name = ctx.ID().getText() if ctx.ID() else None
        if name is None:
            return None
        capacity = 0
        if ctx.expr():
            capacity_val = self._eval_const_expr(ctx.expr(), allow_symbolic=True)
            capacity = capacity_val
        msg_types = [t.getText() for t in ctx.typename()] or ['mtype']
        self.program.channels[name] = Channel(
            name=name, capacity=capacity, message_types=msg_types
        )
        return None
    
    # ==================== 变量声明 ====================
    
    def visitVarDecl(self, ctx: PromelaParser.VarDeclContext):
        if ctx.typename() is None:
            return None
        
        var_type = self._get_var_type(ctx.typename())
        var_type_str = ctx.typename().getText()
        
        for var_item in ctx.varItem():
            result = self._parse_var_item(var_item)
            if result is None:
                continue
            name, is_array, array_size, init_value = result
            
            variable = Variable(
                name=name, var_type=var_type, is_array=is_array,
                array_size=array_size, initial_value=init_value,
                is_global=(self.current_process is None)
            )
            
            if self.current_process is None:
                self.program.global_variables[name] = variable
            else:
                self.current_process.local_variables[name] = variable
                # 追踪局部变量声明
                self.local_var_declarations[name] = var_type_str
        
        return None
    
    def _parse_var_item(self, ctx):
        if ctx is None or ctx.ID() is None:
            return None
        
        name = ctx.ID().getText()
        is_array = False
        array_size = None
        init_value = None
        
        exprs = ctx.expr() if ctx.expr() else []
        if exprs:
            text = ctx.getText()
            if '[' in text: 
                is_array = True
                array_size = self._eval_const_expr(exprs[0])
                if len(exprs) >= 2:
                    init_value = self._visit_expr(exprs[1])
            else:
                init_value = self._visit_expr(exprs[0])
        
        return name, is_array, array_size, init_value
    
    def _get_var_type(self, ctx) -> VarType:
        if ctx is None: 
            return VarType.INT
        type_mapping = {
            'bit': VarType.BIT, 'bool': VarType.BOOL, 'byte': VarType.BYTE,
            'short': VarType.SHORT, 'int': VarType.INT, 'mtype': VarType.MTYPE,
            'chan': VarType.CHAN, 'pid': VarType.PID,
        }
        return type_mapping.get(ctx.getText(), VarType.INT)
    
    # ==================== Proctype声明 ====================
    
    def visitProctype(self, ctx:  PromelaParser.ProctypeContext):
        is_active = False
        active_count = 1
        
        full_text = ctx.getText()
        if 'active' in full_text:
            is_active = True
            match = re.search(r'active\[(\d+)\]', full_text)
            if match: 
                active_count = int(match.group(1))
        
        name = ctx.ID().getText() if ctx.ID() else "unnamed"
        self._debug(f"Processing proctype: {name}")
        
        parameters = []
        self.parameter_names = set()
        self.channel_parameter_names = set()
        if ctx.paramList():
            for param_group in ctx.paramList().paramGroup():
                if param_group.typename() is None:
                    continue
                param_type = param_group.typename().getText()
                for id_node in param_group.ID():
                    param_name = id_node.getText()
                    parameters.append((param_name, param_type))
                    self.parameter_names.add(param_name)
                    # 识别通道类型参数
                    if param_type == 'chan': 
                        self.channel_parameter_names.add(param_name)
        
        process = Process(
            name=name, states={}, transitions=[], local_variables={},
            parameters=parameters, is_active=is_active, active_count=active_count
        )
        
        self.current_process = process
        self.current_state = None
        self.collected_labels = []
        self.break_target_stack = []
        self.state_entry_assignments = {}
        self.local_var_declarations = {}
        
        if ctx.sequence():
            self._collect_labels_from_sequence(ctx.sequence())
            self._debug(f"Collected labels: {self.collected_labels}")
        
        for label in self.collected_labels:
            process.states[label] = State(name=label)
        
        if ctx.sequence():
            self._process_proctype_sequence(ctx.sequence(), finalize=True)
        
        if self.collected_labels and process.initial_state is None:
            initial = self.collected_labels[0]
            process.initial_state = initial
            process.states[initial].is_initial = True
        
        self._cleanup_internal_states(process)
        
        # 保存状态入口赋值信息
        process.state_entry_assignments = copy.deepcopy(self.state_entry_assignments)
        process.local_var_types = copy.deepcopy(self.local_var_declarations)
        
        if parameters:
            template = ProcessTemplate(
                name=name, parameters=parameters,
                states=copy.deepcopy(process.states),
                transitions=copy.deepcopy(process.transitions),
                local_variables=copy.deepcopy(process.local_variables),
                initial_state=process.initial_state,
                state_entry_assignments=copy.deepcopy(self.state_entry_assignments)
            )
            template.local_var_types = copy.deepcopy(self.local_var_declarations)
            template.channel_parameter_names = copy.copy(self.channel_parameter_names)
            self.process_templates[name] = template
        elif is_active:
            for i in range(active_count):
                if active_count > 1:
                    instance_name = f"{name}_{i}"
                    proc_copy = self._copy_process(process, instance_name)
                    self.program.processes[instance_name] = proc_copy
                else:
                    self.program.processes[name] = process
        else:
            self.program.processes[name] = process
        
        self.current_process = None
        return None
    
    def _cleanup_internal_states(self, process:  Process):
        used_states = set()
        for trans in process.transitions:
            used_states.add(trans.source)
            used_states.add(trans.target)
        
        states_to_remove = []
        for state_name in process.states:
            if state_name.startswith('__') and state_name not in used_states: 
                states_to_remove.append(state_name)
        
        for state_name in states_to_remove: 
            del process.states[state_name]
    
    def _copy_process(self, process: Process, new_name: str) -> Process:
        new_proc = Process(
            name=new_name,
            states=copy.deepcopy(process.states),
            transitions=copy.deepcopy(process.transitions),
            local_variables=copy.deepcopy(process.local_variables),
            parameters=process.parameters.copy(),
            initial_state=process.initial_state,
            is_active=process.is_active,
            active_count=1
        )
        if hasattr(process, 'state_entry_assignments'):
            new_proc.state_entry_assignments = copy.deepcopy(process.state_entry_assignments)
        if hasattr(process, 'local_var_types'):
            new_proc.local_var_types = copy.deepcopy(process.local_var_types)
        return new_proc
    
    # ==================== 标签收集 ====================
    
    def _collect_labels_from_sequence(self, ctx):
        if ctx is None: 
            return
        for step in ctx.step():
            self._collect_labels_from_step(step)
    
    def _collect_labels_from_step(self, ctx):
        if ctx is None:
            return
        
        if ctx.getChildCount() >= 2:
            first, second = ctx.getChild(0), ctx.getChild(1)
            if hasattr(first, 'getSymbol') and hasattr(second, 'getText'):
                if second.getText() == ':':
                    label = first.getText()
                    if label not in self.collected_labels: 
                        self.collected_labels.append(label)
        
        if ctx.varDecl() or ctx.xrxsDecl():
            return
        
        stmts = ctx.stmt()
        if stmts: 
            for stmt in stmts:
                self._collect_labels_from_stmt(stmt)
    
    def _collect_labels_from_stmt(self, ctx):
        if ctx is None:
            return
        
        ctx_class = type(ctx).__name__
        
        if ctx_class == 'LabeledStmtContext':
            for i in range(ctx.getChildCount()):
                child = ctx.getChild(i)
                if hasattr(child, 'getSymbol'):
                    token = child.getSymbol()
                    if token.type == PromelaLexer.ID:
                        label = child.getText()
                        if label not in self.collected_labels: 
                            self.collected_labels.append(label)
                        break
                elif hasattr(child, 'getText') and child.getText() == ':':
                    break
            if ctx.stmt():
                self._collect_labels_from_stmt(ctx.stmt())
        
        elif ctx_class in ['IfStmtContext', 'DoStmtContext']: 
            if ctx.optionList():
                for option in ctx.optionList().option():
                    if option.sequence():
                        self._collect_labels_from_sequence(option.sequence())
        
        elif ctx_class in ['AtomicStmtContext', 'DstepStmtContext', 'BlockStmtContext']: 
            if ctx.sequence():
                self._collect_labels_from_sequence(ctx.sequence())
    
    # ==================== 序列处理 ====================
    
    def _process_proctype_sequence(self, ctx, finalize: bool = False):
        if ctx is None: 
            return
        
        steps = list(ctx.step())
        self._debug(f"Processing sequence with {len(steps)} steps")
        current_actions = []
        
        if self.current_state is None:
            # Executable statements before the first user label are part of
            # process initialisation.  The old visitor started at the first
            # label and incorrectly attached these statements to that label's
            # outgoing edges.  Give every process an explicit entry PC.
            initial_state_name = f"__entry_{self.current_process.name}"
            self.current_process.states[initial_state_name] = State(
                name=initial_state_name, is_initial=True
            )
            self.current_state = initial_state_name
            self.current_process.initial_state = initial_state_name
        
        i = 0
        while i < len(steps):
            step = steps[i]
            
            label = self._get_step_label(step)
            if label: 
                if (self.current_state and self.current_state.startswith('__entry_')
                        and not current_actions
                        and not any(t.source == self.current_state
                                    for t in self.current_process.transitions)):
                    # A proctype can begin directly at its first label after
                    # declarations.  Keep the synthetic entry PC reachable
                    # instead of deleting it while still using it as the
                    # process initial state.
                    self.current_process.transitions.append(Transition(
                        source=self.current_state, target=label,
                        guard=None, actions=[]
                    ))
                self.current_state = label
                current_actions = []
                i += 1
                continue
            
            if step.varDecl():
                self.visit(step.varDecl())
                i += 1
                continue
            
            if step.xrxsDecl():
                i += 1
                continue
            
            stmts = step.stmt()
            if stmts: 
                stmt = stmts[0]
                ctx_class = type(stmt).__name__
                
                if ctx_class == 'DoStmtContext': 
                    remaining_steps = steps[i+1:]
                    next_label_offset = self._find_next_label_offset(remaining_steps)
                    
                    if next_label_offset is not None:
                        steps_to_process = remaining_steps[:next_label_offset]
                        self._process_do_stmt_with_remaining(stmt, current_actions.copy(), steps_to_process)
                        current_actions = []
                        i = i + 1 + next_label_offset
                        continue
                    else:
                        self._process_do_stmt_with_remaining(stmt, current_actions.copy(), remaining_steps)
                        current_actions = []
                        break
                
                elif ctx_class == 'IfStmtContext': 
                    remaining_steps = steps[i+1:]
                    next_label_offset = self._find_next_label_offset(remaining_steps)
                    
                    if next_label_offset is not None:
                        steps_to_process = remaining_steps[:next_label_offset]
                        self._process_if_stmt_with_remaining(stmt, current_actions.copy(), steps_to_process)
                        current_actions = []
                        i = i + 1 + next_label_offset
                        continue
                    else: 
                        self._process_if_stmt_with_remaining(stmt, current_actions.copy(), remaining_steps)
                        current_actions = []
                        break
                else:
                    self._process_stmt_in_sequence(stmt, current_actions)
            
            i += 1

        if finalize and current_actions and self.current_state and self.current_process:
            # Preserve executable statements after the final label (for
            # example CLOSED: st[i] = ST_CLOSED).  Previously they vanished
            # because there was no following goto/choice to flush the action
            # buffer, which left observable state variables stale forever.
            end_state = f"__end_{self.current_process.name}"
            self.current_process.states[end_state] = State(name=end_state, is_end=True)
            self.current_process.transitions.append(Transition(
                source=self.current_state, target=end_state,
                guard=None, actions=current_actions.copy()
            ))
    
    def _find_next_label_offset(self, steps) -> Optional[int]: 
        for idx, step in enumerate(steps):
            label = self._get_step_label(step)
            if label and label in self.collected_labels:
                return idx
            stmts = step.stmt()
            if stmts: 
                stmt = stmts[0]
                if type(stmt).__name__ == 'LabeledStmtContext':
                    label = self._get_label_from_labeled_stmt(stmt)
                    if label and label in self.collected_labels:
                        return idx
        return None
    
    def _get_step_label(self, ctx) -> Optional[str]:
        if ctx.getChildCount() >= 2:
            first, second = ctx.getChild(0), ctx.getChild(1)
            if hasattr(first, 'getSymbol') and hasattr(second, 'getText'):
                if second.getText() == ':':
                    return first.getText()
        return None
    
    def _process_stmt_in_sequence(self, ctx, current_actions:  List[Action]):
        ctx_class = type(ctx).__name__
        
        if ctx_class == 'LabeledStmtContext':
            label = self._get_label_from_labeled_stmt(ctx)
            if label: 
                if (self.current_state and self.current_state.startswith('__entry_')
                        and not current_actions
                        and not any(t.source == self.current_state
                                    for t in self.current_process.transitions)):
                    self.current_process.transitions.append(Transition(
                        source=self.current_state, target=label,
                        guard=None, actions=[]
                    ))
                self.current_state = label
                current_actions.clear()
            if ctx.stmt():
                self._process_stmt_in_sequence(ctx.stmt(), current_actions)
        
        elif ctx_class == 'GotoStmtContext':
            target = ctx.ID().getText() if ctx.ID() else None
            if target and self.current_state and self.current_process:
                self.current_process.transitions.append(Transition(
                    source=self.current_state, target=target,
                    guard=None, actions=current_actions.copy()
                ))
            current_actions.clear()
        
        elif ctx_class == 'IfStmtContext': 
            self._process_if_stmt(ctx, current_actions.copy())
            current_actions.clear()
        
        elif ctx_class == 'DoStmtContext':
            self._process_do_stmt(ctx, current_actions.copy())
            current_actions.clear()
        
        elif ctx_class in ['AtomicStmtContext', 'DstepStmtContext']:
            raise ValueError(
                f"{ctx_class} inside a proctype is not representable by the current IR; "
                "expand it into explicit labelled microstates"
            )

        elif ctx_class == 'BlockStmtContext':
            if ctx.sequence():
                self._process_proctype_sequence(ctx.sequence())
        
        elif ctx_class == 'ForStmtContext': 
            self._process_for_stmt(ctx, current_actions.copy())
            current_actions.clear()
        
        else:
            action = self._stmt_to_action(ctx)
            if action:
                current_actions.append(action)
    
    def _get_label_from_labeled_stmt(self, ctx) -> Optional[str]:
        for i in range(ctx.getChildCount()):
            child = ctx.getChild(i)
            if hasattr(child, 'getSymbol'):
                token = child.getSymbol()
                if token.type == PromelaLexer.ID:
                    return child.getText()
            elif hasattr(child, 'getText') and child.getText() == ':':
                break
        return None
    
    # ==================== if/do 处理 ====================
    
    def _process_if_stmt(self, ctx, prefix_actions: List[Action]):
        if not self.current_state or not self.current_process:
            return
        
        source_state = self.current_state
        
        group = self._new_choice_group()
        if ctx.optionList():
            for option in ctx.optionList().option():
                self._process_option(option, source_state, prefix_actions.copy(), is_do=False,
                                     choice_group=group)
    
    def _process_if_stmt_with_remaining(self, ctx, prefix_actions:  List[Action], remaining_steps: List):
        if not self.current_state or not self.current_process:
            return
        source_state = self.current_state
        fallthrough_target = None
        post_if_actions = []
        for step in remaining_steps: 
            stmts = step.stmt()
            if stmts: 
                stmt = stmts[0]
                stmt_class = type(stmt).__name__
                if stmt_class == 'GotoStmtContext':
                    fallthrough_target = stmt.ID().getText()
                    break
                else:
                    action = self._stmt_to_action(stmt)
                    if action:
                        post_if_actions.append(action)
        group = self._new_choice_group()
        if ctx.optionList():
            for option in ctx.optionList().option():
                self._process_option(
                    option, source_state, prefix_actions.copy(), is_do=False,
                    choice_group=group, fallthrough_target=fallthrough_target,
                    post_actions=post_if_actions,
                )
    
    def _process_do_stmt(self, ctx, prefix_actions: List[Action]):
        if not self.current_state or not self.current_process:
            return
        source_state = self.current_state
        
        exit_state_name = f"__do_exit_{ctx.start.line}_{ctx.start.column}"
        self.current_process.states[exit_state_name] = State(name=exit_state_name)
        self.break_target_stack.append(exit_state_name)
        
        group = self._new_choice_group()
        if ctx.optionList():
            for option in ctx.optionList().option():
                self._process_option(option, source_state, prefix_actions.copy(), is_do=True,
                                     choice_group=group)
        
        if self.break_target_stack:
            exit_target = self.break_target_stack.pop()
            if exit_target.startswith('__do_exit_'):
                self.current_state = exit_target
    
    def _process_do_stmt_with_remaining(self, ctx, prefix_actions:  List[Action], remaining_steps: List):
        if not self.current_state or not self.current_process:
            return
        source_state = self.current_state
        
        exit_state_name = f"__do_exit_{ctx.start.line}_{ctx.start.column}"
        self.current_process.states[exit_state_name] = State(name=exit_state_name)
        self.break_target_stack.append(exit_state_name)
        
        group = self._new_choice_group()
        if ctx.optionList():
            for option in ctx.optionList().option():
                self._process_option(option, source_state, prefix_actions.copy(), is_do=True,
                                     choice_group=group)
        
        if self.break_target_stack:
            self.break_target_stack.pop()
        self.current_state = exit_state_name
        
        if remaining_steps:
            post_break_actions = []
            for step in remaining_steps:
                label = self._get_step_label(step)
                if label:
                    self.current_state = label
                    post_break_actions = []
                    continue
                
                if step.varDecl():
                    self.visit(step.varDecl())
                    continue
                
                if step.xrxsDecl():
                    continue
                
                stmts = step.stmt()
                if stmts: 
                    stmt = stmts[0]
                    stmt_class = type(stmt).__name__
                    
                    if stmt_class == 'GotoStmtContext':
                        target = stmt.ID().getText()
                        self.current_process.transitions.append(Transition(
                            source=self.current_state, target=target,
                            guard=None, actions=post_break_actions
                        ))
                        post_break_actions = []
                        break
                    elif stmt_class == 'IfStmtContext':
                        self._process_if_stmt_with_remaining(stmt, post_break_actions.copy(),
                                                             remaining_steps[remaining_steps.index(step)+1:])
                        break
                    elif stmt_class == 'DoStmtContext':
                        self._process_do_stmt_with_remaining(stmt, post_break_actions.copy(),
                                                             remaining_steps[remaining_steps.index(step)+1:])
                        break
                    else: 
                        action = self._stmt_to_action(stmt)
                        if action:
                            post_break_actions.append(action)
    
    def _process_option(self, ctx, source_state: str, prefix_actions: List[Action],
                        is_do: bool, choice_group: Optional[str] = None,
                        fallthrough_target: Optional[str] = None,
                        post_actions: Optional[List[Action]] = None,
                        loop_target: Optional[str] = None):
        if ctx.sequence() is None:
            return
        group = choice_group or self._new_choice_group()
        post_actions = list(post_actions or [])
        loop_target = loop_target or (source_state if is_do else None)

        if any(type(stmts[0]).__name__ == 'IfStmtContext'
               for step in ctx.sequence().step()
               for stmts in [step.stmt()] if stmts):
            self._process_option_with_nested_if(
                ctx, source_state, prefix_actions, is_do, group,
                fallthrough_target, post_actions, loop_target,
            )
            return

        results = self._parse_choice_option(ctx, is_do, group)
        for r in results: 
            all_actions = prefix_actions + r.actions
            if r.result_type == OptionResult.GOTO:
                target = r.target_state or source_state
                if r.intermediate_label: 
                    self.current_process.transitions.append(Transition(
                        source=source_state, target=r.intermediate_label,
                        guard=r.guard, actions=all_actions,
                        is_else=r.is_else, choice_group=r.choice_group,
                        prefix_action_count=len(prefix_actions)
                    ))
                    if r.post_label_actions:
                        self.current_process.transitions.append(Transition(
                            source=r.intermediate_label, target=target,
                            guard=None, actions=r.post_label_actions
                        ))
                else:
                    self.current_process.transitions.append(Transition(
                        source=source_state, target=target,
                        guard=r.guard, actions=all_actions,
                        is_else=r.is_else, choice_group=r.choice_group,
                        prefix_action_count=len(prefix_actions)
                    ))
            elif r.result_type == OptionResult.BREAK:
                if self.break_target_stack:
                    break_target = self.break_target_stack[-1]
                    self.current_process.transitions.append(Transition(
                        source=source_state, target=break_target,
                        guard=r.guard, actions=all_actions,
                        is_else=r.is_else, choice_group=r.choice_group,
                        prefix_action_count=len(prefix_actions)
                    ))
            elif r.result_type == OptionResult.CONTINUE and is_do:
                self.current_process.transitions.append(Transition(
                    source=source_state, target=loop_target,
                    guard=r.guard, actions=all_actions,
                    is_else=r.is_else, choice_group=r.choice_group,
                    prefix_action_count=len(prefix_actions), loop_back=True
                ))
            elif r.result_type == OptionResult.FALLTHROUGH:
                target = loop_target if is_do else fallthrough_target
                if target:
                    self.current_process.transitions.append(Transition(
                        source=source_state, target=target,
                        guard=r.guard, actions=all_actions + post_actions,
                        is_else=r.is_else, choice_group=r.choice_group,
                        prefix_action_count=len(prefix_actions),
                        loop_back=bool(loop_target and target == loop_target),
                    ))

    def _process_option_with_nested_if(
        self, ctx, source_state: str, prefix_actions: List[Action], is_do: bool,
        group: str, fallthrough_target: Optional[str], post_actions: List[Action],
        loop_target: Optional[str],
    ):
        """Compile nested choices as CFG states instead of flattening them.

        The edge into the nested state remains an option in the outer choice;
        inner options get their own choice group.  Consequently an outer else
        sees all of its real siblings, and channel/assignment prefixes execute
        before any inner guard is evaluated.
        """
        steps = list(ctx.sequence().step())
        guard = None
        start = 0
        if steps:
            stmts = steps[0].stmt()
            if (stmts and self._step_has_arrow(steps[0])
                    and type(stmts[0]).__name__ == 'ExprStmtContext'):
                guard = self._visit_expr(stmts[0].expr())
                start = 1
        self._compile_structured_steps(
            steps[start:], source_state, list(prefix_actions), guard,
            self._option_is_else(ctx), group, len(prefix_actions),
            fallthrough_target, post_actions, loop_target,
        )

    def _compile_structured_steps(
        self, steps: List, source_state: str, actions: List[Action],
        guard: Optional[Expression], is_else: bool, choice_group: Optional[str],
        prefix_count: int, fallthrough_target: Optional[str],
        post_actions: List[Action], loop_target: Optional[str],
    ):
        for index, step in enumerate(steps):
            if step.varDecl():
                self.visit(step.varDecl())
                continue
            if step.xrxsDecl():
                continue
            stmts = step.stmt()
            if not stmts:
                continue
            stmt = stmts[0]
            kind = type(stmt).__name__
            if kind == 'IfStmtContext':
                nested_state = self._new_internal_state('nested_if')
                self.current_process.transitions.append(Transition(
                    source=source_state, target=nested_state, guard=guard,
                    actions=actions.copy(), is_else=is_else,
                    choice_group=choice_group, prefix_action_count=prefix_count,
                ))
                remaining = steps[index + 1:]
                if remaining:
                    join_state = self._new_internal_state('nested_join')
                    inner_fallthrough = join_state
                else:
                    join_state = None
                    inner_fallthrough = fallthrough_target or loop_target
                inner_group = self._new_choice_group()
                if stmt.optionList():
                    for option in stmt.optionList().option():
                        self._process_option(
                            option, nested_state, [], is_do=False,
                            choice_group=inner_group,
                            fallthrough_target=inner_fallthrough,
                            loop_target=loop_target,
                        )
                if join_state:
                    self._compile_structured_steps(
                        remaining, join_state, [], None, False, None, 0,
                        fallthrough_target, post_actions, loop_target,
                    )
                return
            if kind == 'GotoStmtContext':
                self.current_process.transitions.append(Transition(
                    source=source_state, target=stmt.ID().getText(), guard=guard,
                    actions=actions.copy(), is_else=is_else,
                    choice_group=choice_group, prefix_action_count=prefix_count,
                ))
                return
            if kind == 'BreakStmtContext':
                if not self.break_target_stack:
                    raise ValueError("break outside do loop")
                self.current_process.transitions.append(Transition(
                    source=source_state, target=self.break_target_stack[-1], guard=guard,
                    actions=actions.copy(), is_else=is_else,
                    choice_group=choice_group, prefix_action_count=prefix_count,
                ))
                return
            if kind == 'DoStmtContext':
                raise ValueError("Nested do inside an option requires explicit labelled states")
            action = self._stmt_to_action(stmt)
            if action:
                actions.append(action)

        target = fallthrough_target or loop_target
        if target:
            self.current_process.transitions.append(Transition(
                source=source_state, target=target, guard=guard,
                actions=actions + list(post_actions), is_else=is_else,
                choice_group=choice_group, prefix_action_count=prefix_count,
                loop_back=bool(loop_target and target == loop_target),
            ))
    
    def _parse_option_sequence(self, seq_ctx, is_do: bool) -> List[OptionParseResult]:
        if seq_ctx is None:
            return [OptionParseResult(
                result_type=OptionResult.CONTINUE if is_do else OptionResult.FALLTHROUGH
            )]
        
        steps = list(seq_ctx.step())
        guard = None
        current_actions = []
        first_stmt_processed = False
        i = 0
        
        while i < len(steps):
            step = steps[i]
            
            if self._is_else_step(step):
                guard = VarExpr(name='else')
                i += 1
                first_stmt_processed = True
                continue
            
            if step.varDecl():
                self.visit(step.varDecl())
                i += 1
                continue
            
            if step.xrxsDecl():
                i += 1
                continue
            
            stmts = step.stmt()
            if not stmts: 
                i += 1
                continue
            
            stmt = stmts[0]
            ctx_class = type(stmt).__name__
            
            has_arrow = self._step_has_arrow(step)
            
            if not first_stmt_processed and has_arrow and ctx_class == 'ExprStmtContext':
                # The grammar already distinguishes expression statements from
                # channel send/receive statements.  Looking for the characters
                # '!' or '?' here incorrectly rejected valid guards such as
                # !ready and x != y, silently turning them into unconditional
                # branches.
                guard = self._visit_expr(stmt.expr())
                i += 1
                first_stmt_processed = True
                continue
            
            if ctx_class == 'LabeledStmtContext':
                label = self._get_label_from_labeled_stmt(stmt)
                inner_stmt = stmt.stmt()
                post_label_actions = []
                final_target = None
                
                if inner_stmt:
                    inner_class = type(inner_stmt).__name__
                    if inner_class == 'GotoStmtContext':
                        final_target = inner_stmt.ID().getText()
                    else:
                        inner_action = self._stmt_to_action(inner_stmt)
                        if inner_action:
                            post_label_actions.append(inner_action)
                
                for j in range(i + 1, len(steps)):
                    r_step = steps[j]
                    r_stmts = r_step.stmt()
                    if r_stmts: 
                        r_stmt = r_stmts[0]
                        r_class = type(r_stmt).__name__
                        if r_class == 'GotoStmtContext':
                            final_target = r_stmt.ID().getText()
                            break
                        elif r_class == 'BreakStmtContext':
                            break
                        else: 
                            r_action = self._stmt_to_action(r_stmt)
                            if r_action:
                                post_label_actions.append(r_action)
                
                if label: 
                    return [OptionParseResult(
                        result_type=OptionResult.GOTO,
                        target_state=final_target,
                        guard=guard,
                        actions=current_actions.copy(),
                        intermediate_label=label,
                        post_label_actions=post_label_actions
                    )]
            
            if ctx_class == 'GotoStmtContext':
                target = stmt.ID().getText() if stmt.ID() else None
                return [OptionParseResult(
                    result_type=OptionResult.GOTO, target_state=target,
                    guard=guard, actions=current_actions.copy()
                )]
            
            elif ctx_class == 'BreakStmtContext':
                return [OptionParseResult(
                    result_type=OptionResult.BREAK,
                    guard=guard, actions=current_actions.copy()
                )]
            
            elif ctx_class == 'IfStmtContext':
                raise RuntimeError("Nested if must be compiled through explicit CFG states")
            
            action = self._stmt_to_action(stmt)
            if action:
                current_actions.append(action)
            
            first_stmt_processed = True
            i += 1
        
        return [OptionParseResult(
            result_type=OptionResult.CONTINUE if is_do else OptionResult.FALLTHROUGH,
            guard=guard, actions=current_actions.copy()
        )]

    def _process_for_stmt(self, ctx, prefix_actions: List[Action]):
        if not self.current_state or not self.current_process:
            return

        var_name = ctx.ID().getText()
        min_expr = self._visit_expr(ctx.expr(0))
        max_expr = self._visit_expr(ctx.expr(1))

        base = f"__for_{var_name}_{ctx.start.line}_{ctx.start.column}"
        states = {n: f"{base}_{n}" for n in ['cond', 'body', 'incr', 'exit']}

        for name in states.values():
            self.current_process.states[name] = State(name=name)

        self.current_process.transitions.append(Transition(
            source=self.current_state, target=states['cond'],
            guard=None,
            actions=prefix_actions + [AssignAction(target=VarExpr(name=var_name), value=min_expr)]
        ))

        self.current_process.transitions.append(Transition(
            source=states['cond'], target=states['body'],
            guard=BinaryExpr(left=VarExpr(name=var_name), op='<=', right=max_expr)
        ))
        self.current_process.transitions.append(Transition(
            source=states['cond'], target=states['exit'],
            guard=BinaryExpr(left=VarExpr(name=var_name), op='>', right=max_expr)
        ))

        self.current_state = states['body']

        if ctx.sequence():
            self._process_proctype_sequence(ctx.sequence())
            if self.current_state:
                self.current_process.transitions.append(Transition(
                    source=self.current_state, target=states['incr'],
                    guard=None, actions=[]
                ))
        else:
            self.current_process.transitions.append(Transition(
                source=states['body'], target=states['incr'],
                guard=None, actions=[]
            ))

        self.current_process.transitions.append(Transition(
            source=states['incr'], target=states['cond'],
            guard=None,
            actions=[AssignAction(
                target=VarExpr(name=var_name),
                value=BinaryExpr(left=VarExpr(name=var_name), op='+', right=ConstExpr(value=1))
            )]
        ))

        self.current_state = states['exit']
    
    def _step_has_arrow(self, step_ctx) -> bool:
        for i in range(step_ctx.getChildCount()):
            child = step_ctx.getChild(i)
            if hasattr(child, 'getText') and child.getText() == '->':
                return True
        return False
    
    def _is_else_step(self, step_ctx) -> bool:
        for i in range(step_ctx.getChildCount()):
            child = step_ctx.getChild(i)
            if hasattr(child, 'getText') and child.getText() == 'else':
                return True
        return False
    
    def _stmt_to_action(self, stmt) -> Optional[Action]: 
        ctx_class = type(stmt).__name__

        if ctx_class == 'AssertStmtContext':
            raise ValueError(
                "Promela assert is not yet represented in IR; convert it to an "
                "explicit invariant/LTL property instead of silently dropping it"
            )
        
        handlers = {
            'SendStatementContext': self._parse_send_action,
            'ReceiveStatementContext': self._parse_receive_action,
            'AssignStatementContext':  self._parse_assign_action,
            'SkipStmtContext': lambda _: SkipAction(),
            'ExprStmtContext': self._parse_expr_stmt_action,
            'SelectStmtContext': self._parse_select_action,
        }
        
        handler = handlers.get(ctx_class)
        return handler(stmt) if handler else None
    
    def _parse_select_action(self, ctx) -> Optional[SelectAction]:
        if not ctx.ID() or len(ctx.expr()) < 2:
            return None
        return SelectAction(
            target=VarExpr(name=ctx.ID().getText()),
            min_val=self._visit_expr(ctx.expr(0)),
            max_val=self._visit_expr(ctx.expr(1))
        )
    
    # ==================== Init进程 ====================
    
    def visitInit(self, ctx: PromelaParser.InitContext):
        process = Process(
            name="init", states={}, transitions=[], local_variables={},
            parameters=[], is_active=True, active_count=1
        )
        
        self.current_process = process
        self.init_assignments = {}  # 重置
        
        if ctx.sequence():
            self._process_init_sequence(ctx.sequence())
        
        # 将 init 块中的赋值保存到 program 中
        self.program.init_assignments = self.init_assignments.copy()
        
        self.program.init_process = process
        self.current_process = None
        return None
    
    
    def _process_init_sequence(self, ctx):
        if ctx is None:
            return
        for step in ctx.step():
            self._process_init_step(step)
    
    def _process_init_step(self, ctx):
        if ctx.varDecl():
            self.visit(ctx.varDecl())
            return
        
        stmts = ctx.stmt()
        if stmts: 
            for stmt in stmts:
                self._process_init_stmt(stmt)
    
    def _process_init_stmt(self, ctx):
        ctx_class = type(ctx).__name__
        
        if ctx_class == 'RunStmtContext':
            self._handle_run_stmt(ctx)
        elif ctx_class in ['BlockStmtContext', 'AtomicStmtContext']:
            if ctx.sequence():
                self._process_init_sequence(ctx.sequence())
        # 新增：处理赋值语句
        elif ctx_class == 'AssignStatementContext':
            self._handle_init_assignment(ctx)
    
    # 新增方法
    def _handle_init_assignment(self, ctx):
        """处理 init 块中的赋值语句"""
        assignment = ctx.assignment()
        if assignment is None:
            return
        
        # 只处理简单赋值 (var = value)
        if assignment.getChildCount() == 3 and assignment.getChild(1).getText() == '=':
            target = self._get_varref_full_name(assignment.varRef())
            value = assignment.expr().getText()
            
        # 不解析 define 宏，保留原始符号名称
        # if value in self.defines:
        #     value = self.defines[value]
            
            self.init_assignments[target] = value

    def _get_varref_full_name(self, varref_ctx) -> str:
        """获取变量引用的完整名称，包括数组索引"""
        if varref_ctx is None:
            return ""
        
        ids = varref_ctx.ID()
        exprs = varref_ctx.expr() if varref_ctx.expr() else []
        
        name = ids[0].getText() if ids else varref_ctx.getText()
        
        if exprs:
            # 有数组索引
            index = exprs[0].getText()
            return f"{name}[{index}]"
        
        return name

    def _handle_run_stmt(self, ctx):
        proc_name = ctx.ID().getText() if ctx.ID() else None
        if proc_name is None:
            return
        
        arguments = []
        if ctx.argList():
            for expr in ctx.argList().expr():
                arguments.append(expr.getText())
        
        self.run_statements.append(RunStatement(proctype_name=proc_name, arguments=arguments))
    
    def _instantiate_processes(self):
        for run_stmt in self.run_statements: 
            proc_name = run_stmt.proctype_name
            
            if proc_name not in self.process_templates:
                continue
            
            template = self.process_templates[proc_name]
            
            if proc_name not in self.process_instance_count:
                self.process_instance_count[proc_name] = 0
            
            instance_id = self.process_instance_count[proc_name]
            self.process_instance_count[proc_name] += 1
            
            param_mapping = {}
            non_channel_params = {}  # 新增：非通道参数映射
            channel_param_names = getattr(template, 'channel_parameter_names', set())
            
            for i, (param_name, param_type) in enumerate(template.parameters):
                if i < len(run_stmt.arguments):
                    arg_value = run_stmt.arguments[i]
                    param_mapping[param_name] = arg_value
                    # 如果不是通道参数，记录为非通道参数
                    if param_name not in channel_param_names: 
                        non_channel_params[param_name] = (param_type, arg_value)
            
            instance_name = f"{proc_name}_{run_stmt.arguments[0]}" if run_stmt.arguments else f"{proc_name}_{instance_id}"
            
            process = self._instantiate_process(template, instance_name, param_mapping, non_channel_params)
            self.program.processes[instance_name] = process
    
    def _instantiate_process(self, template: ProcessTemplate, instance_name: str,
                            param_mapping: Dict[str, str], 
                            non_channel_params:  Dict[str, Tuple[str, str]] = None) -> Process:
        process = Process(
            name=instance_name,
            states=copy.deepcopy(template.states),
            transitions=[],
            local_variables=copy.deepcopy(template.local_variables),
            parameters=[],
            initial_state=template.initial_state,
            is_active=True,
            active_count=1
        )
        
        # 只替换通道参数，不替换其他参数
        channel_param_mapping = {}
        channel_param_names = getattr(template, 'channel_parameter_names', set())
        for param_name, param_value in param_mapping.items():
            if param_name in channel_param_names: 
                channel_param_mapping[param_name] = param_value
        
        for trans in template.transitions:
            # 只用通道参数映射进行替换
            new_trans = self._substitute_transition(trans, channel_param_mapping, instance_name)
            process.transitions.append(new_trans)
        
        # 复制状态入口赋值信息
        if hasattr(template, 'state_entry_assignments'):
            process.state_entry_assignments = copy.deepcopy(template.state_entry_assignments)
        if hasattr(template, 'local_var_types'):
            process.local_var_types = copy.deepcopy(template.local_var_types)
        
        # 将非通道参数作为局部变量，并记录其初始值
        if non_channel_params:
            if not hasattr(process, 'parameter_variables'):
                process.parameter_variables = {}
            for param_name, (param_type, param_value) in non_channel_params.items():
                process.parameter_variables[param_name] = {
                    'type':  param_type,
                    'value': param_value
                }
                # 同时添加到 local_var_types
                if hasattr(process, 'local_var_types'):
                    process.local_var_types[param_name] = param_type
        
        return process
    
    def _substitute_transition(self, trans: Transition, param_mapping: Dict[str, str],
                               instance_name: str) -> Transition:
        new_actions = []
        
        for action in trans.actions:
            if isinstance(action, SendAction):
                new_actions.append(SendAction(
                    channel=param_mapping.get(action.channel, action.channel),
                    messages=action.messages.copy()
                ))
            elif isinstance(action, ReceiveAction):
                new_actions.append(ReceiveAction(
                    channel=param_mapping.get(action.channel, action.channel),
                    variables=action.variables.copy()
                ))
            elif isinstance(action, AssignAction):
                # 替换赋值操作中的参数引用
                new_target = self._substitute_expr(action.target, param_mapping)
                new_value = self._substitute_expr(action.value, param_mapping)
                new_actions.append(AssignAction(target=new_target, value=new_value))
            else:
                new_actions.append(action)
        
        # 替换 guard 中的参数引用
        new_guard = self._substitute_expr(trans.guard, param_mapping) if trans.guard else None
        
        return Transition(
            source=trans.source, target=trans.target,
            guard=new_guard, actions=new_actions, is_atomic=trans.is_atomic,
            priority=trans.priority, is_else=trans.is_else,
            choice_group=(f"{instance_name}::{trans.choice_group}"
                          if trans.choice_group else None),
            prefix_action_count=trans.prefix_action_count,
            loop_back=trans.loop_back
        )
    
    def _substitute_expr(self, expr: Expression, param_mapping: Dict[str, str]) -> Expression:
        """递归替换表达式中的参数引用"""
        if expr is None:
            return None
        
        if isinstance(expr, VarExpr):
            # 如果变量名在参数映射中，替换为实际值
            if expr.name in param_mapping:
                new_value = param_mapping[expr.name]
                # 尝试解析为数字
                try: 
                    return ConstExpr(value=int(new_value))
                except ValueError:
                    return VarExpr(name=new_value, index=expr.index, field=expr.field)
            # 替换索引表达式中的参数
            if expr.index:
                new_index = self._substitute_expr(expr.index, param_mapping)
                return VarExpr(name=expr.name, index=new_index, field=expr.field)
            return expr
        
        elif isinstance(expr, BinaryExpr):
            return BinaryExpr(
                left=self._substitute_expr(expr.left, param_mapping),
                op=expr.op,
                right=self._substitute_expr(expr.right, param_mapping)
            )
        
        elif isinstance(expr, UnaryExpr):
            return UnaryExpr(
                op=expr.op,
                operand=self._substitute_expr(expr.operand, param_mapping)
            )
        
        elif isinstance(expr, ConstExpr):
            return expr
        
        return expr
    
    # ==================== 动作解析 ====================
    
    def _parse_send_action(self, ctx) -> Optional[SendAction]:
        send_stmt = ctx.sendStmt() if hasattr(ctx, 'sendStmt') else ctx
        if send_stmt is None:
            return None
        channel = None
        messages = []
        if hasattr(send_stmt, 'varRef') and send_stmt.varRef():
            channel = self._get_varref_name(send_stmt.varRef())
        if hasattr(send_stmt, 'argList') and send_stmt.argList():
            for expr in send_stmt.argList().expr():
                msg = expr.getText()
                msg = msg.rstrip(';')
                if msg.endswith('->'):
                    msg = msg[:-2].rstrip()
                messages.append(msg)
        if channel is None: 
            match = re.match(r'(\w+)\s*!\s*(\w+)', ctx.getText())
            if match:
                channel, messages = match.group(1), [match.group(2)]
        return SendAction(channel=channel, messages=messages) if channel else None
    
    def _parse_receive_action(self, ctx) -> Optional[ReceiveAction]:
        recv_stmt = ctx.receiveStmt() if hasattr(ctx, 'receiveStmt') else ctx
        if recv_stmt is None: 
            return None
        
        channel = None
        variables = []
        
        if hasattr(recv_stmt, 'varRef') and recv_stmt.varRef():
            channel = self._get_varref_name(recv_stmt.varRef())
        
        if hasattr(recv_stmt, 'recvArgs') and recv_stmt.recvArgs():
            for recv_arg in recv_stmt.recvArgs().recvArg():
                if hasattr(recv_arg, 'expr') and recv_arg.expr():
                    var_text = recv_arg.expr().getText()
                    # 【修复】如果接收参数中包含 ->，说明解析器贪婪匹配了
                    # 只取 -> 之前的部分作为接收变量
                    if '->' in var_text:
                        var_text = var_text.split('->')[0].strip()
                    variables.append(var_text)
        
        if channel is None: 
            match = re.match(r'(\w+)\s*\?\s*(\w+)', ctx.getText())
            if match:
                channel, variables = match.group(1), [match.group(2)]
        
        return ReceiveAction(channel=channel, variables=variables) if channel else None
    
    def _get_varref_name(self, varref_ctx) -> str:
        if varref_ctx.ID():
            ids = varref_ctx.ID()
            if ids: 
                return ids[0].getText()
        return varref_ctx.getText()
    
    def _parse_assign_action(self, ctx) -> Optional[AssignAction]: 
        assignment = ctx.assignment()
        
        if assignment.getChildCount() == 2:
            op = assignment.getChild(1).getText()
            var_expr = self._visit_varref(assignment.varRef())
            op_str = '+' if op == '++' else '-'
            return AssignAction(
                target=var_expr,
                value=BinaryExpr(left=var_expr, op=op_str, right=ConstExpr(1))
            )
        
        if assignment.getChildCount() == 3 and assignment.getChild(1).getText() == '=': 
            target = self._visit_varref(assignment.varRef())
            value = self._visit_expr(assignment.expr())
            return AssignAction(target=target, value=value)
        
        return None
    
    def _parse_expr_stmt_action(self, ctx) -> Optional[Action]: 
        text = ctx.getText()
        if '?' in text and '??' not in text:
            match = re.match(r'(\w+)\s*\?\s*(\w+)', text)
            if match: 
                return ReceiveAction(channel=match.group(1), variables=[match.group(2)])
        return None
    
    # ==================== 表达式 ====================
    
    def _visit_expr(self, ctx) -> Optional[Expression]:
        if ctx is None:
            return None
        
        ctx_class = type(ctx).__name__
        
        simple_handlers = {
            'NumberExprContext': lambda c: ConstExpr(value=int(c.NUMBER().getText())),
            'TrueExprContext': lambda _: ConstExpr(value=True),
            'FalseExprContext':  lambda _: ConstExpr(value=False),
            'TimeoutExprContext': lambda _: VarExpr(name='timeout'),
        }
        
        if ctx_class in simple_handlers: 
            return simple_handlers[ctx_class](ctx)
        
        if ctx_class == 'VarRefExprContext':
            return self._visit_varref(ctx.varRef()) if ctx.varRef() else VarExpr(name=ctx.getText())
        
        if ctx_class == 'ParenExprContext': 
            return self._visit_expr(ctx.expr()) if ctx.expr() else None
        
        if ctx_class == 'NotExprContext': 
            return UnaryExpr(op='!', operand=self._visit_expr(ctx.expr())) if ctx.expr() else None
        
        if ctx_class == 'EqualityExprContext':
            exprs = ctx.expr()
            if exprs and len(exprs) >= 2:
                op = '=='
                for i in range(ctx.getChildCount()):
                    child_text = ctx.getChild(i).getText()
                    if child_text in ['==', '!=']: 
                        op = child_text
                        break
                return BinaryExpr(
                    left=self._visit_expr(exprs[0]),
                    op=op,
                    right=self._visit_expr(exprs[1])
                )
        
        if hasattr(ctx, 'expr') and callable(ctx.expr):
            exprs = ctx.expr()
            if isinstance(exprs, list) and len(exprs) >= 2:
                return BinaryExpr(
                    left=self._visit_expr(exprs[0]),
                    op=self._get_binary_operator(ctx),
                    right=self._visit_expr(exprs[1])
                )
        
        text = ctx.getText()
        if text.lstrip('-').isdigit():
            return ConstExpr(value=int(text))
        return VarExpr(name=text)
    
    def _visit_varref(self, ctx) -> VarExpr: 
        ids = ctx.ID()
        exprs = ctx.expr() if ctx.expr() else []
        
        name = ids[0].getText() if ids else ctx.getText()
        index = self._visit_expr(exprs[0]) if exprs else None
        
        return VarExpr(name=name, index=index)
    
    def _get_binary_operator(self, ctx) -> str:
        # Do not infer an operator from the grammar rule name: each of the
        # relational/additive/multiplicative rules contains several operators.
        # The old implementation silently changed >= to <, - to +, and / or %
        # to *.  Read the actual terminal between the two operands instead.
        supported = {'==', '!=', '<', '<=', '>', '>=', '+', '-', '*', '/', '%',
                     '&&', '||', '&', '|', '^', '<<', '>>'}
        for child in ctx.children or []:
            text = child.getText()
            if text in supported:
                return text
        raise ValueError(f"Unsupported binary operator in expression: {ctx.getText()}")
    
    def _eval_const_expr(self, ctx, allow_symbolic:  bool = False):
        if ctx is None:
            return 0 if not allow_symbolic else None
        text = ctx.getText()
        try:
            return int(text)
        except ValueError:
            pass
        if text in self.defines:
            val = self.defines[text]
            try:
                return int(val)
            except ValueError:
                return val if allow_symbolic else 0
        return text if allow_symbolic else 0


# ==================== 变量追踪和简化输出 ====================
class VariableTracker:
    """追踪变量赋值并生成状态入口赋值，区分trigger和action，过滤共性赋值"""
    
    def __init__(self, program:  ProgramModel):
        self.program = program
        self.global_var_names = set(program.global_variables.keys())
    
    def analyze_process(self, process: Process) -> Dict:   
        """分析进程，提取变量信息，区分trigger和action，过滤掉状态入口的共性赋值"""
        result = {
            'name': process.name,
            'states': list(process.states.keys()),
            'initial_state': process.initial_state,
            'local_vars': {},
            'local_initial_values': {},
            'parameter_variables': {},
            'state_entry_assignments':   {},
            'simplified_transitions': []
        }
        
        # 收集局部变量类型
        if hasattr(process, 'local_var_types'):
            result['local_vars'] = process.local_var_types.copy()
        else:
            for var_name, var in process.local_variables.items():
                result['local_vars'][var_name] = var.var_type.value

        for var_name, var in process.local_variables.items():
            if var.initial_value is not None:
                result['local_initial_values'][var_name] = format_expression(var.initial_value)
        
        # 收集参数变量（非通道类型的参数）
        if hasattr(process, 'parameter_variables'):
            result['parameter_variables'] = process.parameter_variables.copy()
        
        # 用于检查变量是否是 mtype 类型的局部变量
        mtype_local_vars = set()
        for var_name, var_type in result['local_vars'].items():
            if var_type == 'mtype': 
                mtype_local_vars.add(var_name)
        
        # Prefix statements are kept in-order in `operations`.  Older versions
        # extracted common assignments into state_entry_assignments, which
        # made guards read the old value and repeated prefixes on do back-edges.
        result['state_entry_assignments'] = {}
        
        # 第二遍：生成简化的转换，过滤掉状态入口的共性赋值
        for trans in process.transitions:
            source = trans.source
            target = trans.target
            
            triggers = []
            actions = []
            operations = []

            for action_index, action in enumerate(trans.actions):
                if isinstance(action, ReceiveAction):
                    # 检查接收的变量是否是 mtype 类型的局部变量
                    is_var = False
                    if action.variables:
                        for var in action.variables:
                            if var in mtype_local_vars:
                                is_var = True
                                break
                    
                    operation = {
                        'type': 'receive',
                        'channel': action.channel,
                        'variables': action.variables,
                        'is_variable': is_var
                    }
                    triggers.append(operation)
                    operations.append(operation)
                elif isinstance(action, SendAction):
                    # 检查发送的消息是否是 mtype 类型的局部变量
                    is_var = False
                    if action.messages:
                        for msg in action.messages:
                            if msg in mtype_local_vars:
                                is_var = True
                                break
                    
                    operation = {
                        'type': 'send',
                        'channel': action.channel,
                        'messages': action.messages,
                        'is_variable':  is_var
                    }
                    triggers.append(operation)
                    operations.append(operation)
                elif isinstance(action, AssignAction):
                    if isinstance(action.target, VarExpr):
                        var_name = action.target.name
                        if action.target.index:
                            var_key = f"{var_name}[{format_expression(action.target.index)}]"
                        else:
                            var_key = var_name
                        value_str = format_expression(action.value)
                        
                        operation = {
                            'type': 'assign',
                            'target': format_expression(action.target),
                            'value': format_expression(action.value)
                        }
                        actions.append(operation)
                        operations.append(operation)
                elif isinstance(action, SkipAction):
                    actions.append({'type': 'skip'})
                elif isinstance(action, SelectAction):
                    operation = {
                        'type': 'select',
                        'target': format_expression(action.target),
                        'min_val': format_expression(action.min_val),
                        'max_val': format_expression(action.max_val)
                    }
                    actions.append(operation)
                    operations.append(operation)
            
            guard_str = format_expression(trans.guard) if trans.guard else None
            
            result['simplified_transitions'].append(SimplifiedTransition(
                source=source,
                target=target,
                guard=guard_str,
                triggers=triggers,
                actions=actions,
                operations=operations,
                is_else=getattr(trans, 'is_else', False),
                choice_group=getattr(trans, 'choice_group', None),
                loop_back=getattr(trans, 'loop_back', False),
                prefix_action_count=getattr(trans, 'prefix_action_count', 0)
            ))
        
        return result
    
    def _is_channel_variable(self, channel_name: str) -> bool:
        """检查通道名是否是变量（参数传入的通道）"""
        return channel_name not in self.program.channels


def format_expression(expr: Expression) -> str:
    """格式化表达式为字符串"""
    if expr is None:
        return "None"
    if isinstance(expr, ConstExpr):
        return str(expr.value)
    elif isinstance(expr, VarExpr):
        result = expr.name
        if expr.index:
            result += f"[{format_expression(expr.index)}]"
        if expr.field:
            result += f".{expr.field}"
        return result
    elif isinstance(expr, BinaryExpr):
        return f"({format_expression(expr.left)} {expr.op} {format_expression(expr.right)})"
    elif isinstance(expr, UnaryExpr):
        return f"{expr.op}{format_expression(expr.operand)}"
    return str(expr)




def parse_pml(pml_code: str, silent: bool = False, debug: bool = False) -> ProgramModel:
    if re.search(r'^\s*#\s*(?:if|ifdef|ifndef|elif|else|endif)\b', pml_code,
                 flags=re.MULTILINE):
        raise ValueError(
            "Conditional preprocessor directives must be resolved before PML->IR "
            "conversion (run cpp/spin preprocessing for the selected configuration)."
        )

    # Extract Spin LTL declarations before feeding the remaining text to the
    # grammar.  A small balanced-brace scanner is used so nested parentheses do
    # not truncate a property.
    ltl_raw = {}
    spans = []
    header = re.compile(r'\bltl\s+([A-Za-z_]\w*)\s*\{', re.IGNORECASE)
    for match in header.finditer(pml_code):
        start_body = match.end()
        depth = 1
        i = start_body
        while i < len(pml_code) and depth:
            if pml_code[i] == '{':
                depth += 1
            elif pml_code[i] == '}':
                depth -= 1
            i += 1
        if depth:
            raise ValueError(f"Unclosed LTL property {match.group(1)}")
        ltl_raw[match.group(1)] = pml_code[start_body:i - 1].strip()
        spans.append((match.start(), i))
    parse_text = pml_code
    for start, end in reversed(spans):
        # Preserve line numbers for diagnostics.
        parse_text = parse_text[:start] + re.sub(r'[^\n]', ' ', parse_text[start:end]) + parse_text[end:]

    input_stream = InputStream(parse_text)
    
    lexer = PromelaLexer(input_stream)
    error_listener = PMLErrorListener()
    lexer.removeErrorListeners()
    lexer.addErrorListener(error_listener)
    
    token_stream = CommonTokenStream(lexer)
    
    parser = PromelaParser(token_stream)
    parser.removeErrorListeners()
    parser.addErrorListener(error_listener)
    
    tree = parser.spec()
    
    if error_listener.errors:
        details = "\n".join(f"  {err}" for err in error_listener.errors[:10])
        if not silent:
            print("语法错误:")
            print(details)
        suffix = "" if len(error_listener.errors) <= 10 else (
            f"\n  ... and {len(error_listener.errors) - 10} more error(s)"
        )
        raise ValueError(f"Promela syntax error(s):\n{details}{suffix}")
    
    visitor = PMLVisitorImpl(debug=debug)
    program = visitor.visit(tree)
    program.ltl_raw = ltl_raw
    
    return program
