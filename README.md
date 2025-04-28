# StepScope: Servo Step-Response Metrics in MATLAB/Octave

> Controls engineers waste time eyeballing plots or rewriting rise-time and settling-time scripts for every servo test capture. StepScope reads a time-response CSV and reports interpolated rise, delay, overshoot, peak, settling, ripple, and monotonicity using base MATLAB or Octave.

**Stack:** MATLAB

**Status:** v0.13.0 development checkpoint (2025-04-28)

## Recent checkpoints
- v0.8.0 (2023-09-21): add settling-time band detection and steady-state ripple
- v0.9.0 (2023-09-25): expand bound the plateau window and validate band options implementation notes in DEVLOG
- v0.10.0 (2023-10-08): record bound the plateau window and validate band options implementation notes in DEVLOG
- v0.11.0 (2024-09-22): bound the plateau window and validate band options
- v0.12.0 (2025-04-25): add fixed-width scorecard formatter and wire it into stepmetrics
- v0.13.0 (2025-04-28): summarize interpolate settling exits and harden metric extraction logic implementation notes in DEVLOG

## Next milestone
- v0.14.0: interpolate settling exits and harden metric extraction logic
