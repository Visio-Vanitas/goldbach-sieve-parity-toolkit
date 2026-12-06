#!/usr/bin/env python3
"""Repository TCB, toolchain, and privacy/hygiene audit (stdlib only)."""
import json
import re
import tomllib
from pathlib import Path

root = Path(__file__).resolve().parents[1]
lean = root / "lean"

assert (lean / "lean-toolchain").read_text(encoding="utf-8").strip() == "leanprover/lean4:v4.36.0"
config = tomllib.loads((lean / "lakefile.toml").read_text(encoding="utf-8"))
assert config["defaultTargets"] == ["Toolkit"]
assert config["leanOptions"]["autoImplicit"] is False
assert config["leanOptions"]["relaxedAutoImplicit"] is False
manifest = json.loads((lean / "lake-manifest.json").read_text(encoding="utf-8"))
assert next(p for p in manifest["packages"] if p["name"] == "mathlib")["rev"] == (
    "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
)


def strip_lean_comments_and_strings(text: str) -> str:
    out, i, depth = [], 0, 0
    while i < len(text):
        pair = text[i : i + 2]
        if depth:
            if pair == "/-":
                depth += 1
                i += 2
            elif pair == "-/":
                depth -= 1
                i += 2
            else:
                i += 1
        elif pair == "/-":
            depth = 1
            out.append(" ")
            i += 2
        elif pair == "--":
            end = text.find("\n", i)
            i = len(text) if end < 0 else end
        elif text[i] == '"':
            out.append(" ")
            i += 1
            while i < len(text):
                if text[i] == "\\":
                    i += 2
                elif text[i] == '"':
                    i += 1
                    break
                else:
                    i += 1
        else:
            out.append(text[i])
            i += 1
    assert depth == 0, "Unclosed Lean block comment"
    return "".join(out)


lean_files = sorted(p for p in lean.rglob("*.lean") if ".lake" not in p.parts)
assert len(lean_files) >= 48, f"Expected >= 48 Lean files, found {len(lean_files)}"
for path in lean_files:
    raw = path.read_text(encoding="utf-8")
    code = strip_lean_comments_and_strings(raw)
    assert not re.search(r"\b(sorry|admit|native_decide|Float|axiom|unsafe)\b", code), f"Forbidden token in {path}"
    assert not re.search(r"set_option\s+(?:autoImplicit|relaxedAutoImplicit)\s+true", code), f"autoImplicit enabled in {path}"
    assert not re.search(r"set_option\s+backward\.", code), f"backward option in {path}"

# Verify no paper artifacts
assert not (root / "paper").exists()
assert not any(
    p.suffix in {".tex", ".bib", ".pdf"}
    for p in root.rglob("*")
    if ".lake" not in p.parts and ".git" not in p.parts
)

# Strict privacy & path leak scan across tracked text files
forbidden_patterns = [
    r"/Users/",
    r"/Volumes/",
    r"disillusion",
    r"\bmoark\b",
    r"RTX\s*5090",
    r"gpt-6\.",
    r"Antigravity",
    r"goldbach-factgraph",
]
for path in sorted(root.rglob("*")):
    if not path.is_file():
        continue
    if any(part in {".git", ".lake", "bin", "__pycache__"} for part in path.parts):
        continue
    if path.suffix == ".log" and path.parent.name == "verification":
        continue
    if path.name == "audit_repo.py":
        continue
    text = path.read_text(encoding="utf-8", errors="ignore")
    for pat in forbidden_patterns:
        m = re.search(pat, text)
        assert m is None, f"Privacy/hygiene violation ({pat}) in {path}: {m.group(0)}"

print(f"AUDIT PASS: {len(lean_files)} Lean files; pinned toolchain & Mathlib; zero forbidden tokens; zero privacy/path leaks.")
