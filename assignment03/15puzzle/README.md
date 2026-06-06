# Assignment 03 — 15-Puzzle

## Goal

Cover property: from reset at empty cell (0,0), eventually reach solved board after visiting all 15 non-start cells.

## What we implemented

- `visited` bit-map over board positions; mark empty-cell location each move
- `all_other_15_visited` — all indices 1..15 seen
- **Property P** (cover) — `solution && all_other_15_visited` after start at (0,0)
- BMC proof via `15puzzle.tcl` (`prove -property puzzle.A`, shortest trace)

## Files

- `15puzzle.sv` — Puzzle DUT + visit tracking + cover `A`
- `15puzzle.tcl` — BMC engine proof script

## Run

```tcl
jaspergold -tcl 15puzzle.tcl
```
