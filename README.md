# StepScope: Servo Step-Response Metrics in MATLAB/Octave

Controls engineers waste time eyeballing plots or rewriting rise-time and settling-time scripts for every servo test capture. StepScope reads a time-response CSV and reports interpolated rise, delay, overshoot, peak, settling, ripple, and monotonicity using base MATLAB or Octave.

**Stack:** MATLAB  
**Edition:** Public  
**Maintainer:** Alpha Insiders

## Features
- Interpolated 10-50-90 percent crossing times on uneven grids
- Median final-plateau estimate with bounded plateau window
- Direction-aware overshoot, peak time, settling band, and steady ripple
- Formatted text scorecard plus synthetic regression tests

## Quick start
```bash
stepmetrics('sample/step_sample.csv');   or   stepmetrics('run.csv', struct('tol', 0.05));   then test_stepmetrics
```

## Project layout
- `CHANGELOG.md`
- `LICENSE`
- `README.md`
- `VERSION`
- `docs/DEVLOG.md`
- `format_step_report.m`
- `sample/step_sample.csv`
- `step_metrics.m`
- `stepmetrics.m`
- `test_stepmetrics.m`

## Versioning
This repository follows a versioned commit timeline: each commit in the history records a concrete milestone, starting from 0.1.0 up to v1.0.0. See `CHANGELOG.md` for the full release timeline.

## License
MIT © 2026 Alpha Insiders
