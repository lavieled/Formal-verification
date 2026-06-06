# Formal Verification

Hardware formal verification course work (Technion). SystemVerilog/Verilog properties and JasperGold Tcl scripts — source and READMEs only (see `.gitignore`).

## Prerequisites

- [JasperGold](https://www.cadence.com/en_US/home/tools/system-design-and-verification/formal-and-static-verification/jasper-gold-verification-platform.html) (or course VM with `jaspergold` on PATH)
- Run each module from its directory so relative `analyze` paths resolve

## Assignments

| Module | Status | Description |
|--------|--------|-------------|
| [assignment01](assignment01/) | Partial | Traffic-light SVA properties (P1 only) |
| [assignment02](assignment02/) | Complete | Elevator assume/assert/cover properties |
| [assignment03](assignment03/) | Complete | FIFO ordering, req/gnt observer, 15-puzzle cover |
| [assignment04](assignment04/) | Complete | Cooperative verification on message calculator |

## Run (typical)

```tcl
cd <assignment-dir>
jaspergold -tcl setup.tcl    # assignments 01–02
jaspergold -tcl <name>.tcl    # assignment03 subdirs, assignment04
```
