#!/usr/bin/env python3
"""Load and validate JSON-defined LTL and CTL properties."""

import json
import re
from pathlib import Path


def _validate_properties(raw, kind: str) -> dict[str, str]:
    if raw is None:
        return {}
    if not isinstance(raw, dict):
        raise ValueError(f"{kind} properties must be an object of name/formula pairs")
    properties: dict[str, str] = {}
    for name, formula in raw.items():
        if not isinstance(name, str) or not re.fullmatch(r"[A-Za-z_]\w*", name):
            raise ValueError(f"Invalid {kind} property name: {name!r}")
        if not isinstance(formula, str) or not formula.strip():
            raise ValueError(f"{kind} property {name!r} must have a non-empty string formula")
        properties[name] = formula.strip()
    return properties


def load_property_file(path: Path) -> tuple[str | None, dict[str, str], dict[str, str]]:
    """Return optional mode plus validated LTL and CTL properties.

    The legacy ``properties`` key remains an alias for ``ltl_properties``.
    """
    raw = json.loads(path.read_text(encoding="utf-8"))
    mode = None
    ctl_raw = {}
    if isinstance(raw, dict) and (
            "properties" in raw or "ltl_properties" in raw or "ctl_properties" in raw):
        mode = raw.get("mode")
        ltl_raw = raw.get("ltl_properties", raw.get("properties", {}))
        ctl_raw = raw.get("ctl_properties", {})
    else:
        ltl_raw = raw
    ltl = _validate_properties(ltl_raw, "LTL")
    ctl = _validate_properties(ctl_raw, "CTL")
    if not ltl and not ctl:
        raise ValueError("Property JSON must contain at least one LTL or CTL property")
    if mode is not None and mode not in {"merge", "replace"}:
        raise ValueError(f"Unsupported property mode {mode!r}; use 'merge' or 'replace'")
    overlap = set(ltl) & set(ctl)
    if overlap:
        raise ValueError(f"Property names must be unique across LTL and CTL: {sorted(overlap)}")
    return mode, ltl, ctl
