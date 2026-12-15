"""Promela backend for the existing statement-normalized JSON IR.

Follows thesis algorithm 3-1: declarations, shared process templates,
initial-state-first labels, do/if/sequential control flow, and run instances.
One edge contains at most one primitive statement; no atomic merging of edges.
"""

from __future__ import annotations

from collections import defaultdict
import re


def ir_to_promela(model) -> str:
    if model.ctl_properties:
        raise ValueError("Promela cannot check CTL; export the base IR without CTL properties")
    types = {"bit", "bool", "byte", "short", "int", "mtype", "pid"}

    def ident(name):
        if not re.fullmatch(r"[A-Za-z_][A-Za-z_0-9]*", name):
            raise ValueError(f"Invalid Promela identifier: {name!r}")
        return name

    def expr(value, aliases=None):
        text = str(value)
        names = {"True": "true", "False": "false", "TRUE": "true", "FALSE": "false"}
        names.update(aliases or {})
        return re.sub(r"\b[A-Za-z_]\w*\b", lambda m: names.get(m[0], m[0]), text)

    def declaration(name, kind, initial=None, size=None):
        kind = "bool" if kind == "boolean" else kind
        if kind not in types:
            raise ValueError(f"Unsupported Promela variable type: {kind!r}")
        suffix = ""
        if size is not None:
            if not isinstance(size, int) or size < 1:
                raise ValueError(f"Invalid array size for {name}: {size}")
            suffix = f"[{size}]"
        value = "" if initial is None else f" = {expr(initial)}"
        return f"{kind} {ident(name)}{suffix}{value}"

    lines = ["/* Generated from normalized IR; internal states are preserved. */"]
    for name, value in model.constants.items():
        lines.append(f"#define {ident(name)} ({expr(value)})")
    if model.mtype:
        lines.append("mtype = { " + ", ".join(ident(m) for m in model.mtype) + " };")
    for name in model.channels:
        details = model.channel_details[name]
        capacity, fields = details["capacity"], details["types"]
        if not isinstance(capacity, int) or capacity < 1 or not fields:
            raise ValueError(f"{name}: a positive buffered channel is required")
        if any(field not in types for field in fields):
            raise ValueError(f"{name}: unsupported channel field types {fields}")
        lines.append(f"chan {ident(name)} = [{capacity}] of {{ {', '.join(fields)} }};")
    initializers = dict(model.init_assignments)
    property_aliases = {}
    for var in model.global_variables:
        size = var.get("size") if var.get("is_array") else None
        lines.append(declaration(var["name"], var["type"], var.get("initial_value"), size) + ";")
        if size is not None:
            for i in range(size):
                property_aliases[f"{var['name']}_{i}"] = f"{var['name']}[{i}]"
            for i, value in var.get("initial_values", {}).items():
                initializers.setdefault(f"{var['name']}[{i}]", value)

    # Alpha-normalize only explicit channel bindings and control-state names.
    # Numeric constants and global variables are never guessed as parameters.
    groups, instances = {}, []
    for proc in model.processes:
        ident(proc.name)
        if proc.state_entry_assignments:
            raise ValueError(f"{proc.name}: regenerate legacy state_entry_assignments as edges")
        if proc.initial_state not in proc.states:
            raise ValueError(f"{proc.name}: initial state is not declared")
        states = list(dict.fromkeys([proc.initial_state] + proc.states))
        for state in states:
            ident(state)
        labels = {state: f"S{i}" for i, state in enumerate(states)}
        channels = list(dict.fromkeys(t.channel for edge in proc.transitions for t in edge.triggers))
        aliases = {name: f"ir_chan_{i}" for i, name in enumerate(channels)}
        globals_ = {var['name'] for var in model.global_variables}
        if set(aliases.values()) & (set(proc.local_vars) | set(model.constants) | globals_ | set(model.mtype)):
            raise ValueError(f"{proc.name}: generated channel parameter name collision")
        parameters = [(name, info["type"]) for name, info in proc.parameter_vars.items()]
        local = [(name, kind, expr(proc.local_initial_values.get(name), aliases)
                  if name in proc.local_initial_values else None)
                 for name, kind in proc.local_vars.items() if name not in proc.parameter_vars]
        by_source = defaultdict(list)
        canonical = []
        for edge in proc.transitions:
            if edge.source not in labels or edge.target not in labels:
                raise ValueError(f"{proc.name}: transition references an undeclared state")
            count = len(edge.triggers) + len(edge.actions) + bool(edge.guard) + edge.is_timeout + edge.is_else
            if count > 1:
                raise ValueError(f"{proc.name}:{edge.source}: split multiple operations into normalized edges")
            if edge.is_else and not edge.choice_group:
                raise ValueError(f"{proc.name}:{edge.source}: else requires choice_group")
            if edge.triggers:
                trigger = edge.triggers[0]
                if trigger.channel not in model.channels:
                    raise ValueError(f"Unknown channel: {trigger.channel}")
                values = (trigger.variables if trigger.action_type == "receive" else trigger.messages)
                values = values or [trigger.message]
                if len(values) != len(model.channel_details[trigger.channel]["types"]):
                    raise ValueError(f"{trigger.channel}: message field count mismatch")
                if trigger.action_type not in {"send", "receive"}:
                    raise ValueError(f"Unsupported channel operation: {trigger.action_type}")
                op = aliases[trigger.channel] + ("?" if trigger.action_type == "receive" else "!")
                statement = op + ", ".join(expr(v, aliases) for v in values)
                enabled = (f"{aliases[trigger.channel]}?[{', '.join(expr(v, aliases) for v in values)}]"
                           if trigger.action_type == "receive" else f"nfull({aliases[trigger.channel]})")
            elif edge.actions:
                action = edge.actions[0]
                if not hasattr(action, "value"):
                    raise ValueError("Expand select actions before Promela generation")
                statement = f"{expr(action.target, aliases)} = {expr(action.value, aliases)}"
                enabled = "true"
            else:
                statement = "timeout" if edge.is_timeout else expr(edge.guard or "true", aliases)
                enabled = statement
            by_source[edge.source].append((edge, statement, enabled))
            canonical.append((labels[edge.source], labels[edge.target], statement, edge.is_else))
        # Include else sibling membership in the structural template signature.
        group_ids = {group: i for i, group in enumerate(dict.fromkeys(
            e.choice_group for e in proc.transitions if e.choice_group))}
        markers = tuple(tuple(state.startswith(prefix) for prefix in ("end", "accept", "progress"))
                        for state in states)
        key = (tuple(local), tuple(parameters), tuple(canonical), markers,
               tuple(group_ids.get(e.choice_group) for e in proc.transitions))
        if key not in groups:
            name = f"IRP_{len(groups)}"
            if name in set(model.constants) | set(model.mtype) | set(model.channels) | globals_:
                raise ValueError(f"Generated process name collision: {name}")
            groups[key] = name
            formals = [f"chan {value}" for value in aliases.values()]
            formals += [declaration(name, kind) for name, kind in parameters]
            lines += ["", f"/* Source instance: {proc.name} */", f"proctype {name}({'; '.join(formals)}) {{"]
            lines += ["    " + declaration(name, kind, value) + ";" for name, kind, value in local]
            terminal = "ir_finished"
            while terminal in states:
                terminal += "_"
            for state in states:
                lines.append(f"{state}:")
                edges = by_source[state]
                if not edges:
                    lines.append(f"    goto {terminal};")
                    continue
                loop = any(e.target == state for e, _, _ in edges)
                sequential = len(edges) == 1 and not loop and not (
                    edges[0][0].guard or edges[0][0].is_timeout or edges[0][0].is_else)
                if not sequential:
                    lines.append("    do" if loop else "    if")
                for edge, statement, _ in edges:
                    if edge.is_else:
                        siblings = [ready for other, _, ready in edges
                                    if other.choice_group == edge.choice_group and not other.is_else]
                        if any(other.is_timeout for other, _, _ in edges):
                            raise ValueError("Do not mix timeout and else at one choice point")
                        # Explicit complement also supports else alongside channel statements.
                        if any("nfull(" in s for s in siblings):
                            # SPIN rejects negated nfull(); native else is the exact complement.
                            statement = "else"
                        else:
                            statement = "!(" + " || ".join(f"({s})" for s in siblings or ["false"]) + ")"
                    if sequential:
                        lines.append(f"    {statement}; goto {edge.target};")
                    else:
                        condition = not edge.triggers and not edge.actions
                        if loop and edge.target == state:
                            tail = " -> skip" if condition else ""
                        else:
                            tail = (" -> " if condition else "; ") + f"goto {edge.target}"
                        lines.append(f"    :: {statement}{tail}")
                if not sequential:
                    lines.append("    od;" if loop else "    fi;")
            lines += [f"{terminal}: skip", "}"]
        arguments = channels + [expr(proc.parameter_vars[name]["value"]) for name, _ in parameters]
        instances.append((proc.name, groups[key], arguments))

    lines += ["", "init {", "    atomic {"]
    lines += [f"        {expr(target)} = {expr(value)};" for target, value in initializers.items()]
    for instance, template, arguments in instances:
        lines.append(f"        run {template}({', '.join(arguments)}); /* {instance} */")
    lines += ["    }", "}"]
    words = {"always": "[]", "eventually": "<>", "implies": "->", "equivalent": "<->",
             "until": "U", "release": "V", "next": "X"}
    for name, formula in model.ltl_properties.items():
        if "@" in formula or re.search(r"\b(?:" + "|".join(re.escape(p.name) for p in model.processes) + r")_", formula):
            raise ValueError("Process-PC/remote properties need an explicit observation mapping; use base IR")
        text = expr(formula, property_aliases)
        text = re.sub(r"\b(?:" + "|".join(words) + r")\b", lambda m: words[m[0].lower()], text, flags=re.I)
        lines.append(f"ltl {ident(name)} {{ {text} }}")
    return "\n".join(lines) + "\n"
