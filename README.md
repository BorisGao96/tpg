# TPG Reverse Engineering Project

Go ELF reverse engineering and source reconstruction workspace.

## Project baseline

- Goal: source-level reconstruction, aiming for a buildable Go project.
- Third-party dependencies: identify module versions; do not vendor or copy dependency source.
- Disassembly: maintain a unified analysis database; export critical functions separately.
- Tooling: evaluate a primary tool and auxiliary tools before selection.
- Dynamic validation: only after static analysis, in an isolated environment.
- Reconstruction: balance buildability and behavioral fidelity; temporary placeholders must be explicitly marked and cannot pass final acceptance.
- Configuration: map keys, types, defaults, runtime overrides, and consuming functions.
- Function batches: adaptive, based on complexity, dependency relationships, and measured effort.

## Repository layout

See `docs/workflow_spec.md` and `docs/project_structure.md`.

## Status

Project scaffolding only. No binary analysis or function reconstruction has been performed by this repository initialization commit.
