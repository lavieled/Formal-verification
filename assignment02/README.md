# Assignment 02 — Elevator

## Goal

Specify assumptions, assertions, and cover properties for a multi-floor elevator model.

## What we implemented

| Item | Kind | Behavior |
|------|------|----------|
| prop_1, prop_2 | assume | Floor moves up/down when engine is GO |
| prop_Q1a | assume | Floor stable when engine STOP |
| prop_Q1b | assume | Single one-hot floor at reset (aux `first_cycle`) |
| prop_Q2, Q3 | assert | No motion past basement / roof |
| prop_Q4 | assert | Doors open only when engine stopped |
| prop_Q5 | assert | Floor-0 request eventually served |
| prop_Q6–Q9 | cover | Light stability, up/down tours, round-trip loop |

## Files

```
assignment02/
├── elevator.sv
├── elevator_pkg.sv
├── properties.sv     # Assumes, asserts, covers + bind
└── setup.tcl
```

## Build / run

```tcl
jaspergold -tcl setup.tcl
```
