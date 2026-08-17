#!/usr/bin/env python3
"""Structural validation for aerospace.toml.

Generic on purpose — checks structural invariants (valid TOML, gaps present,
modes referenced actually exist, on-window-detected rules well-formed) rather
than phase-specific expected values, so it doesn't need to be rewritten every
time aerospace.toml changes. Run this before overwriting the live config, then
`aerospace reload-config --warnings-as-errors` against the real process after.

Usage:
    scripts/validate_aerospace_toml.py [path/to/aerospace.toml]

Defaults to aerospace/.config/aerospace/aerospace.toml in this repo.
"""

import re
import sys
import tomllib
from pathlib import Path

DEFAULT_PATH = Path(__file__).resolve().parent.parent / "aerospace/.config/aerospace/aerospace.toml"

MODE_ACTION_RE = re.compile(r"^mode\s+(\S+)$")


def check_required_scalars(config, errors):
    required_types = {
        "config-version": int,
        "start-at-login": bool,
        "auto-reload-config": bool,
        "default-root-container-layout": str,
        "persistent-workspaces": list,
    }
    for key, expected_type in required_types.items():
        if key not in config:
            errors.append(f"missing required key: {key}")
            continue
        if not isinstance(config[key], expected_type):
            errors.append(f"{key}: expected {expected_type.__name__}, got {type(config[key]).__name__}")


def check_gaps(config, errors):
    gaps = config.get("gaps")
    if not isinstance(gaps, dict):
        errors.append("missing or invalid 'gaps' table")
        return
    for side in ("inner.horizontal", "inner.vertical", "outer.left", "outer.right", "outer.top", "outer.bottom"):
        group, key = side.split(".")
        group_table = gaps.get(group)
        value = group_table.get(key) if isinstance(group_table, dict) else None
        if not isinstance(value, int):
            errors.append(f"gaps.{side}: expected int, got {value!r}")


def check_persistent_workspaces(config, errors):
    workspaces = config.get("persistent-workspaces")
    if not isinstance(workspaces, list) or not workspaces:
        errors.append("persistent-workspaces must be a non-empty list")
        return
    if not all(isinstance(w, str) for w in workspaces):
        errors.append("persistent-workspaces must contain only strings")
    if len(workspaces) != len(set(workspaces)):
        errors.append("persistent-workspaces has duplicate entries")


def collect_mode_tables(config):
    modes = config.get("mode")
    if not isinstance(modes, dict):
        return {}
    return {name: table.get("binding", {}) for name, table in modes.items() if isinstance(table, dict)}


def iter_action_strings(value):
    if isinstance(value, str):
        yield value
    elif isinstance(value, list):
        for item in value:
            if isinstance(item, str):
                yield item


def check_mode_references(config, errors):
    mode_tables = collect_mode_tables(config)
    if "main" not in mode_tables:
        errors.append("missing [mode.main.binding] table")
        return
    for mode_name, bindings in mode_tables.items():
        if not isinstance(bindings, dict):
            errors.append(f"[mode.{mode_name}.binding] is not a table")
            continue
        for key, action in bindings.items():
            for action_str in iter_action_strings(action):
                m = MODE_ACTION_RE.match(action_str)
                if m and m.group(1) not in mode_tables:
                    errors.append(
                        f"mode.{mode_name}.binding.{key} references undefined mode '{m.group(1)}'"
                    )


def check_on_window_detected(config, errors):
    rules = config.get("on-window-detected")
    if rules is None:
        return
    if not isinstance(rules, list):
        errors.append("on-window-detected must be an array of tables")
        return
    for i, rule in enumerate(rules):
        if not isinstance(rule, dict):
            errors.append(f"on-window-detected[{i}] is not a table")
            continue
        cond = rule.get("if")
        if not isinstance(cond, dict) or not any(isinstance(v, str) and v for v in cond.values()):
            errors.append(f"on-window-detected[{i}].if has no usable matcher")
        run = rule.get("run")
        if not isinstance(run, list) or not run or not all(isinstance(r, str) for r in run):
            errors.append(f"on-window-detected[{i}].run must be a non-empty list of strings")


def main():
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_PATH
    if not path.exists():
        print(f"error: file not found: {path}", file=sys.stderr)
        return 1

    try:
        with path.open("rb") as f:
            config = tomllib.load(f)
    except tomllib.TOMLDecodeError as e:
        print(f"error: invalid TOML syntax: {e}", file=sys.stderr)
        return 1

    errors = []
    check_required_scalars(config, errors)
    check_gaps(config, errors)
    check_persistent_workspaces(config, errors)
    check_mode_references(config, errors)
    check_on_window_detected(config, errors)

    if errors:
        print(f"FAILED - {len(errors)} problem(s) in {path}:")
        for e in errors:
            print(f"  - {e}")
        return 1

    print(f"OK - {path} is structurally valid")
    return 0


if __name__ == "__main__":
    sys.exit(main())
