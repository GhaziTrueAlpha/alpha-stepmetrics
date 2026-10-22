# StepScope: Servo Step-Response Metrics in MATLAB/Octave

> Controls engineers waste time eyeballing plots or rewriting rise-time and settling-time scripts for every servo test capture. StepScope reads a time-response CSV and reports interpolated rise, delay, overshoot, peak, settling, ripple, and monotonicity using base MATLAB or Octave.

**Stack:** MATLAB

**Status:** v0.17.0 development checkpoint (2026-10-22)

## Recent checkpoints
- v0.12.0 (2025-04-25): add fixed-width scorecard formatter and wire it into stepmetrics
- v0.13.0 (2025-04-28): summarize interpolate settling exits and harden metric extraction logic implementation notes in DEVLOG
- v0.14.0 (2026-09-05): interpolate settling exits and harden metric extraction logic
- v0.15.0 (2026-09-16): polish add synthetic first-order and underdamped regression checks implementation notes in DEVLOG
- v0.16.0 (2026-10-14): add synthetic first-order and underdamped regression checks
- v0.17.0 (2026-10-22): outline harden option validation duplicate-time rejection and edge tests implementation notes in DEVLOG

## Next milestone
- v0.18.0: harden option validation duplicate-time rejection and edge tests
