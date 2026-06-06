# Assignment 03 — Bounded Proofs

Three independent formal tasks. Run each from its subdirectory.

| Subdir | Module | Property |
|--------|--------|----------|
| [fifo](fifo/) | Sync FIFO | Enqueued data matches dequeued data (watch arbitrary enqueue id) |
| [reqgnt](reqgnt/) | Req/grant observer | Grant only when eligible; age-8 request must be granted |
| [15puzzle](15puzzle/) | 15-puzzle | Cover: solve from (0,0) after visiting all other cells |

## Files

```
assignment03/
├── fifo/       fifo.sv, fifo.tcl
├── reqgnt/     reqgnt.sv, reqgnt.tcl
└── 15puzzle/   15puzzle.sv, 15puzzle.tcl
```

## Build / run

```tcl
cd fifo      && jaspergold -tcl fifo.tcl
cd reqgnt    && jaspergold -tcl reqgnt.tcl
cd 15puzzle  && jaspergold -tcl 15puzzle.tcl
```
