# Assignment 03 — Req/Gnt Observer

## Goal

Model pending request ages (0–8) and assert grant protocol legality.

## What we implemented

- `pend` bit-vector tracks requests by age; `elig` masks legal grant ages (2–8)
- Oldest-eligible `take` selection on grant
- **Property P** — `gnt |-> |elig` and `pend[8] |-> gnt`

## Files

- `reqgnt.sv` — Observer FSM + assert `A`
- `reqgnt.tcl` — Elaborate and clock/reset setup

## Run

```tcl
jaspergold -tcl reqgnt.tcl
```
