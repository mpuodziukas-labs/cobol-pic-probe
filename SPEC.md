# Spec

Goal: replay rate times hours over N synthetic payroll records twice, once with COBOL PIC fixed-point truncation and once with exact decimal arithmetic, and report the loss in total and per field.

Inputs: a record count from 1 up to 999,998 (`--records`); the synthetic generator in `probe.py`; the PIC semantics in `cobol_semantics.py`; the COBOL source `payroll.cob` (compiled only when `cobc` is installed).

Outputs: the probe report with the truncated total, the exact total, the loss and the loss as a share of the total; exit code 0, or 1 for a count outside the range.

Success: `make test` exits 0 (pytest green) and `make mutants` exits 0 (every planted edit to the PIC semantics or the probe turns its test file red).

Limits: no real or client data; other compilers, ROUNDED, ON SIZE ERROR, binary fields and storage representation are out of scope. See the README Limitations section.

| step | command | what it proves |
|---|---|---|
| probe | `python3 probe.py --records 47312` | the truncated and exact totals and the loss print for the synthetic run |
| test suite | `make test` | the PIC semantics and probe tests pass in the tree and in a fresh clone |
| mutation pass | `make mutants` | each planted edit turns its tests red, exit 0 only when all are killed |
