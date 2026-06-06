# Assignment 01 — Traffic Light

## Goal

Write SVA properties for a traffic-light controller (`traffic_light.v`) and bind them via `properties.v`.

## What we implemented

| Property | Behavior |
|----------|----------|
| P1 | At least one light is red each cycle |
| P2–P4 | Car light state transitions: RED→RED/GREEN, GREEN→YELLOW/GREEN, YELLOW→RED/YELLOW |
| P5 | Car light is always a valid color (RED, GREEN, or YELLOW) |
| P6 | Pedestrian light is RED or GREEN |
| P7–P8 | Mutual exclusion: pedestrian GREEN ⇒ car RED; car GREEN ⇒ pedestrian RED |
| P9–P10 | Same-cycle handoff: light turns green only if the other was red last cycle |
| P11–P12 | Liveness: GREEN car / RED pedestrian phases eventually end (`s_eventually`) |

Part B: `pedestrian_light` widened to `[1:0]` to match encoded light states.

## Files

```
assignment01/
├── traffic_light.v   # DUT
├── state_pkg.v       # Light color encoding
├── properties.v      # Bound assertions (submit file)
└── setup.tcl         # JasperGold flow
```

## Build / run

```tcl
jaspergold -tcl setup.tcl
```
