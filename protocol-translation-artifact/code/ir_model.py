"""
PML中间表示(IR)模型定义
用于将PML AST转换为结构化的中间表示，便于后续SMV代码生成
"""

from dataclasses import dataclass, field
from typing import List, Dict, Optional, Set, Tuple, Union
from enum import Enum, auto


# ==================== 枚举类型 ====================
class ChannelType(Enum):
    """通道类型"""
    SYNC = auto()      # 同步通道 (容量为0)
    ASYNC = auto()     # 异步通道 (容量>0)


class VarType(Enum):
    """变量类型"""
    BIT = "bit"
    BOOL = "bool"
    BYTE = "byte"
    SHORT = "short"
    INT = "int"
    MTYPE = "mtype"
    CHAN = "chan"
    PID = "pid"
    UNSIGNED = "unsigned" # Added support for unsigned


class ActionType(Enum):
    """动作类型"""
    SEND = auto()           # 发送消息
    RECEIVE = auto()        # 接收消息
    ASSIGN = auto()         # 赋值
    GUARD = auto()          # 守卫条件
    ASSERT = auto()         # 断言
    SKIP = auto()           # 空操作
    INTERNAL = auto()       # 内部动作
    SELECT = auto()         # 非确定性选择 (select)


# ==================== 表达式 ====================

@dataclass
class Expression:
    """表达式基类"""
    pass


@dataclass
class ConstExpr(Expression):
    """常量表达式"""
    value: Union[int, bool, str]
    

@dataclass
class VarExpr(Expression):
    """变量表达式"""
    name: str
    index: Optional[Expression] = None  # 数组索引
    field: Optional[str] = None         # 结构体字段


@dataclass
class BinaryExpr(Expression):
    """二元表达式"""
    left: Expression
    op: str
    right: Expression


@dataclass
class UnaryExpr(Expression):
    """一元表达式"""
    op: str
    operand: Expression


@dataclass
class ChannelExpr(Expression):
    """通道相关表达式 (len, empty, full等)"""
    func: str  # "len", "empty", "full", "nempty", "nfull"
    channel: str


# ==================== 动作 ====================

@dataclass
class Action:
    """动作基类"""
    action_type: ActionType


@dataclass
class SendAction(Action):
    """发送动作"""
    channel: str
    messages: List[Expression]
    
    def __init__(self, channel: str, messages: List[Expression]):
        super().__init__(ActionType.SEND)
        self.channel = channel
        self.messages = messages


@dataclass
class ReceiveAction(Action):
    """接收动作"""
    channel: str
    variables: List[str]  # 接收到的变量名
    
    def __init__(self, channel: str, variables: List[str]):
        super().__init__(ActionType.RECEIVE)
        self.channel = channel
        self.variables = variables


@dataclass
class AssignAction(Action):
    """赋值动作"""
    target: VarExpr
    value: Expression
    
    def __init__(self, target: VarExpr, value: Expression):
        super().__init__(ActionType.ASSIGN)
        self.target = target
        self.value = value


@dataclass
class SelectAction(Action):
    """非确定性选择动作 select(i : min..max)"""
    target: VarExpr
    min_val: Expression
    max_val: Expression

    def __init__(self, target: VarExpr, min_val: Expression, max_val: Expression):
        super().__init__(ActionType.SELECT)
        self.target = target
        self.min_val = min_val
        self.max_val = max_val


@dataclass
class GuardAction(Action):
    """守卫条件"""
    condition: Expression
    
    def __init__(self, condition: Expression):
        super().__init__(ActionType.GUARD)
        self.condition = condition


@dataclass
class SkipAction(Action):
    """空动作"""
    def __init__(self):
        super().__init__(ActionType.SKIP)


# ==================== 状态转移 ====================

@dataclass
class Transition:
    """状态转移"""
    source: str                      # 源状态
    target: str                      # 目标状态
    guard: Optional[Expression]      # 守卫条件
    actions: List[Action]            # 动作序列
    is_atomic: bool = False          # 是否原子执行
    priority: int = 0                # 优先级
    # Promela `else` is enabled only when every other option in the same
    # if/do choice is disabled.  Keeping this metadata avoids translating
    # `else` into an unconditional SMV edge.
    is_else: bool = False
    choice_group: Optional[str] = None
    # Number of actions executed before entering an immediately following
    # if/do.  These actions must run before option guards are evaluated.
    prefix_action_count: int = 0
    # A do-option that falls through returns to the do head, not to the label
    # preceding statements that were executed before the loop was entered.
    loop_back: bool = False
    
    def get_send_actions(self) -> List[SendAction]:
        """获取所有发送动作"""
        return [a for a in self.actions if isinstance(a, SendAction)]
    
    def get_receive_actions(self) -> List[ReceiveAction]: 
        """获取所有接收动作"""
        return [a for a in self.actions if isinstance(a, ReceiveAction)]
    
    def get_channels_used(self) -> Set[str]:
        """获取使用的所有通道"""
        channels = set()
        for action in self.actions:
            if isinstance(action, SendAction):
                channels.add(action.channel)
            elif isinstance(action, ReceiveAction):
                channels.add(action.channel)
        return channels


# ==================== 状态 ====================

@dataclass
class State: 
    """进程状态"""
    name: str
    is_initial: bool = False
    is_end: bool = False
    is_accept: bool = False
    is_progress: bool = False


# ==================== 通道 ====================

@dataclass
class Channel:
    """通道定义"""
    name: str
    capacity: int
    message_types: List[str]
    channel_type: ChannelType = field(init=False)
    
    def __post_init__(self):
        self.channel_type = ChannelType.SYNC if self.capacity == 0 else ChannelType.ASYNC


# ==================== 变量 ====================

@dataclass
class Variable:
    """变量定义"""
    name: str
    var_type: VarType
    is_array: bool = False
    array_size: Optional[int] = None
    initial_value: Optional[Expression] = None
    is_global: bool = False


# ==================== 进程 ====================

@dataclass
class Process:
    """进程模型"""
    name: str
    states: Dict[str, State]              # 状态名 -> 状态
    transitions: List[Transition]          # 所有转移
    local_variables: Dict[str, Variable]   # 局部变量
    parameters: List[Tuple[str, VarType]]  # 参数列表
    initial_state: Optional[str] = None    # 初始状态
    is_active: bool = False                # 是否为active进程
    active_count: int = 1                  # active进程数量
    
    def get_state_names(self) -> List[str]:
        """获取所有状态名"""
        return list(self.states.keys())
    
    def get_transitions_from(self, state: str) -> List[Transition]:
        """获取从指定状态出发的所有转移"""
        return [t for t in self.transitions if t.source == state]
    
    def get_transitions_to(self, state: str) -> List[Transition]: 
        """获取到达指定状态的所有转移"""
        return [t for t in self.transitions if t.target == state]
    
    def extract_fsm(self) -> 'FiniteStateMachine':
        """提取有限状态机"""
        fsm = FiniteStateMachine(self.name)
        fsm.states = set(self.states.keys())
        fsm.initial_state = self.initial_state
        fsm.final_states = {s.name for s in self.states.values() if s.is_end}
        
        for trans in self.transitions:
            fsm.add_transition(trans.source, trans.target, trans.actions)
        
        return fsm


# ==================== 有限状态机 ====================

@dataclass 
class FSMTransition:
    """FSM转移（简化表示）"""
    source: str
    target: str
    label: str  # 转移标签（如 "SYN!", "ACK?"）
    send_msgs: List[str] = field(default_factory=list)
    recv_msgs: List[str] = field(default_factory=list)


@dataclass
class FiniteStateMachine:
    """有限状态机（用于SMV生成）"""
    name: str
    states: Set[str] = field(default_factory=set)
    initial_state: Optional[str] = None
    final_states: Set[str] = field(default_factory=set)
    transitions: List[FSMTransition] = field(default_factory=list)
    
    def add_transition(self, source: str, target: str, actions: List[Action]):
        """添加转移"""
        label_parts = []
        send_msgs = []
        recv_msgs = []
        
        for action in actions: 
            if isinstance(action, SendAction):
                for msg in action.messages:
                    if isinstance(msg, VarExpr):
                        msg_name = msg.name
                    elif isinstance(msg, ConstExpr):
                        msg_name = str(msg.value)
                    else:
                        msg_name = "msg"
                    send_msgs.append(msg_name)
                    label_parts.append(f"{msg_name}!")
            elif isinstance(action, ReceiveAction):
                for var in action.variables:
                    recv_msgs.append(var)
                    label_parts.append(f"{var}?")
            elif isinstance(action, SelectAction):
                # 简单表示 select 动作
                label_parts.append(f"select({action.target.name})")
        
        label = ";".join(label_parts) if label_parts else "ε"
        
        trans = FSMTransition(
            source=source,
            target=target,
            label=label,
            send_msgs=send_msgs,
            recv_msgs=recv_msgs
        )
        self.transitions.append(trans)


# ==================== MType定义 ====================

@dataclass
class MTypeDefinition:
    """mtype类型定义"""
    values: List[str]


# ==================== 程序模型 ====================

@dataclass
class ProgramModel:
    """完整的PML程序模型"""
    # 全局声明
    mtype_values: List[str] = field(default_factory=list)
    channels: Dict[str, Channel] = field(default_factory=dict)
    global_variables: Dict[str, Variable] = field(default_factory=dict)
    
    # 进程定义
    processes: Dict[str, Process] = field(default_factory=dict)
    init_process: Optional[Process] = None
    
    # 内联定义
    inlines: Dict[str, 'InlineDefinition'] = field(default_factory=dict)
    # 新增：init 块中的全局变量初始化
    init_assignments: Dict[str, str] = field(default_factory=dict)
    # LTL属性
    ltl_properties: Dict[str, Expression] = field(default_factory=dict)
    # The bundled grammar does not parse Spin's `ltl name { ... }` syntax.
    # Preserve the balanced-brace body verbatim so the SMV backend can emit it.
    ltl_raw: Dict[str, str] = field(default_factory=dict)
    
    # 定义宏
    defines: Dict[str, Expression] = field(default_factory=dict)
    
    def get_all_states(self) -> Dict[str, Set[str]]: 
        """获取所有进程的状态"""
        return {name: set(proc.states.keys()) for name, proc in self.processes.items()}
    
    def get_message_types(self) -> Set[str]:
        """获取所有消息类型"""
        return set(self.mtype_values)
    
    def get_channel_topology(self) -> Dict[str, Tuple[str, str]]:
        """
        推断通道拓扑结构
        返回：通道名 -> (发送进程, 接收进程)
        """
        topology = {}
        for chan_name in self.channels:
            senders = set()
            receivers = set()
            for proc_name, proc in self.processes.items():
                for trans in proc.transitions:
                    for action in trans.actions:
                        if isinstance(action, SendAction) and action.channel == chan_name: 
                            senders.add(proc_name)
                        elif isinstance(action, ReceiveAction) and action.channel == chan_name:
                            receivers.add(proc_name)
            if senders and receivers:
                topology[chan_name] = (list(senders)[0], list(receivers)[0])
        return topology


@dataclass
class InlineDefinition: 
    """内联函数定义"""
    name: str
    parameters: List[str]
    body: List[Action]

    
# ==================== 辅助函数 ====================



def create_state_mapping(states: Set[str]) -> Dict[str, int]:
    """为状态创建整数映射"""
    return {state: idx for idx, state in enumerate(sorted(states))}


def sanitize_name(name: str) -> str:
    """清理名称以符合SMV标识符规则"""
    # 替换连字符为下划线
    name = name.replace("-", "_")
    # 确保不以数字开头
    if name and name[0].isdigit():
        name = "_" + name
    return name
