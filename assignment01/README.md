# Assignment 01 — Traffic Light

## Goal

Write SVA properties for a traffic-light controller (`traffic_light.v`) and bind them via `properties.v`.

## What we implemented

- **P1** — At least one of car or pedestrian light is red each cycle (example solution).
- **P2–P12** — Not yet implemented (`// EDIT HERE` placeholders remain).

## Files

```
assignment01/
├── traffic_light.v   # DUT
├── state_pkg.v       # Light color encoding
├── properties.v      # Bound assertions (submit file)
└── setup.tcl         # JasperGold flow (uncomment properties.v analyze when done)
```

## Build / run

```tcl
jaspergold -tcl setup.tcl
```

Uncomment `analyze -sv09 properties.v` in `setup.tcl` once P2–P12 are filled in.
