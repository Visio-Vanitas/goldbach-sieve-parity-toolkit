"""Print local Lean modules in dependency order; never traverse .lake."""
from pathlib import Path
import sys

root = Path(__file__).resolve().parents[1] / "lean"
seen = set()
dirty = {}
pending_only = "--pending" in sys.argv


def visit(module):
    if module in seen:
        return dirty.get(module, False)
    path = root.joinpath(*module.split(".")).with_suffix(".lean")
    if not path.is_file():
        return False
    seen.add(module)
    dependency_dirty = False
    for line in path.read_text(encoding="utf-8").splitlines():
        if line.startswith("import "):
            for dep in line[7:].split():
                dependency_dirty = visit(dep) or dependency_dirty
    artifact = root / ".lake/build/lib/lean" / Path(*module.split("."))
    trace = artifact.with_suffix(".trace")
    needs_build = dependency_dirty or not artifact.with_suffix(".olean").is_file() or not trace.is_file()
    if not needs_build:
        needs_build = path.stat().st_mtime_ns > trace.stat().st_mtime_ns
    dirty[module] = needs_build
    if not pending_only or needs_build:
        print(module)
    return needs_build


visit("Toolkit")
visit("AxiomsAudit")
