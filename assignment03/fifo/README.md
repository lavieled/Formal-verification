# Assignment 03 — FIFO

## Goal

Prove FIFO ordering: data dequeued at the head equals data that was enqueued when Jasper picks a `watch_id`.

## What we implemented

- Auxiliary counters: `enq_id`, `watch_id`, `watch_v`, `watch_data`, `watch_dist`
- **Property P** — When watched item reaches head and dequeue occurs, `deq_data == watch_data`

## Files

- `fifo.sv` — DUT + auxiliary logic + assert `A`
- `fifo.tcl` — `prove -all` with bbox

## Run

```tcl
jaspergold -tcl fifo.tcl
```
