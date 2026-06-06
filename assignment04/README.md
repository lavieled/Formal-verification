# Assignment 04 — Cooperative Verification

## Goal

Use assumptions, stop-points, and assertions so Jasper proves `wrap.valid_id` on the generator/calculator message pipeline.

## What we implemented

- Calculator inline asserts for SET/ADD/SUB/MUL semantics
- `wrap`: `asm_stable_id`, `valid_id` assert, structured `data_in` assume, `id_cnt_skip` assert
- `coop.tcl`: `stopat {generator_i.id_cnt}` to free id for faster proof; `prove -property wrap.valid_id`

## Files

- `coop.sv` — `generator`, `calculator`, `wrap` modules
- `coop.tcl` — Elaborate `wrap`, prove `valid_id`

## Run

```tcl
jaspergold -tcl coop.tcl
```
