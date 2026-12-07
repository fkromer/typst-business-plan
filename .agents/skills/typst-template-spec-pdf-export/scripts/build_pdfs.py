#!/usr/bin/env python3
"""Compile business-plan PDF exports in both required profiles (generic).

Generalizes the manual `typst compile` workflow of the typst-template-spec-pdf-export skill
(RE-2/RE-3, RF-1..RF-4). For each given Typst entry file it

  1. compiles the tracked artifact profile: PDF/A-3b + PDF/UA-1 (RF-3, RF-4,
     PDF 1.7 base) — output next to the entry file, replacing its suffix;
  2. compiles the PDF 2.0 profile (RF-2) into a scratch dir INSIDE the repo
     root (a snap-installed typst cannot write outside the project root);
  3. verifies the export profiles by header (`%PDF-1.7` vs. `%PDF-2.0`);
  4. removes the scratch dir unless `--keep-scratch` is given. Never commit
     scratch outputs.

Works for any entry file whose `--root` contains `lib.typ`, so it also
covers the generic recipe (own data file + wrapper `.typ`, see SKILL.md).
"""
import argparse
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]  # repo root (.agents/skills/<name>/scripts/)

# profile -> (pdf-standard flag, expected header, output location)
PROFILES = {
    "tracked": ("a-3b,ua-1", b"%PDF-1.7", "next-to-entry"),
    "scratch": ("2.0", b"%PDF-2.0", "scratch-dir"),
}


def run(args):
    print(f"  $ {' '.join(str(a) for a in args)}")
    return subprocess.run([str(a) for a in args], capture_output=True, text=True)


def main():
    ap = argparse.ArgumentParser(
        description="Compile Typst entry files into both required PDF export profiles "
        "(PDF/A-3b + PDF/UA-1 and PDF 2.0) and verify the profile headers."
    )
    ap.add_argument("entries", nargs="+", type=Path, help="Typst entry file(s), e.g. template/main_en.typ")
    ap.add_argument(
        "--root",
        type=Path,
        default=ROOT,
        help="typst --root: directory that contains lib.typ (default: repo root)",
    )
    ap.add_argument(
        "--scratch-dir",
        type=Path,
        default=ROOT / ".tmptest",
        help="scratch dir for the PDF 2.0 profile (default: <repo-root>/.tmptest; "
        "must be inside --root because snap-installed typst cannot write elsewhere)",
    )
    ap.add_argument("--keep-scratch", action="store_true", help="do not delete the scratch dir afterwards")
    args = ap.parse_args()

    root = args.root.resolve()
    if not (root / "lib.typ").exists():
        sys.exit(f"ERROR: --root {root} does not contain lib.typ")
    scratch = args.scratch_dir.resolve()
    if not scratch.is_relative_to(root):
        sys.exit(f"ERROR: scratch dir {scratch} is outside --root {root} (snap sandbox)")

    failures = 0
    scratch.mkdir(parents=True, exist_ok=True)
    try:
        for entry in args.entries:
            entry = entry.resolve()
            if not entry.exists():
                print(f"ERROR: entry file {entry} not found")
                failures += 1
                continue
            print(f"\n=== {entry.relative_to(root)} (root: {root}) ===")
            for profile, (standard, header, where) in PROFILES.items():
                out = entry.with_suffix(".pdf") if where == "next-to-entry" else scratch / f"{entry.stem}-2.0.pdf"
                r = run(["typst", "compile", "--root", root, f"--pdf-standard={standard}", entry, out])
                if r.returncode != 0:
                    print(f"  COMPILE FAILED ({profile}): {r.stderr.strip()}")
                    failures += 1
                    continue
                got = out.read_bytes()[:8]
                if got == header:
                    print(f"  OK  {profile}: {out}  header {got.decode()}")
                else:
                    print(f"  HEADER MISMATCH ({profile}): {out} expected {header!r}, got {got!r}")
                    failures += 1
    finally:
        if args.keep_scratch:
            print(f"\nscratch dir kept: {scratch}")
        else:
            print(f"\nremoving scratch dir {scratch}")
            shutil.rmtree(scratch, ignore_errors=True)

    print("\nRESULT:", "PASS" if failures == 0 else f"FAIL ({failures} failures)")
    sys.exit(1 if failures else 0)


if __name__ == "__main__":
    main()
