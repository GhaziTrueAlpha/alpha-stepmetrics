function test_stepmetrics()
%TEST_STEPMETRICS Self-checks for StepScope metric extraction.
here = fileparts(mfilename('fullpath'));
addpath(here);
checks = 0;

t = linspace(0, 8, 4001)';
y = 1 - exp(-t);
m = step_metrics(t, y);
assert(abs(m.y0) < 1e-12, 'initial value');
assert(abs(m.rise_time - log(9)) < 0.01, 'first-order rise time');
assert(abs(m.delay_time - log(2)) < 0.01, 'first-order delay time');
assert(m.overshoot_pct < 0.1, 'no material overshoot');
assert(m.monotonic, 'first-order is monotonic');
assert(m.settled && abs(m.settling_time - log(50)) < 0.05, '2% settling time');
checks = checks + 1;

mf = step_metrics(t, 2 - y);
assert(abs(mf.amp + 1) < 1e-3, 'falling amplitude is negative');
assert(abs(mf.rise_time - log(9)) < 0.02, 'falling rise time');
assert(mf.overshoot_pct < 0.1 && mf.monotonic, 'falling step flags');
checks = checks + 1;

wn = 10; z = 0.5; wd = wn * sqrt(1 - z^2);
t2 = linspace(0, 1.5, 1501)';
y2 = 1 - exp(-z * wn * t2) .* (cos(wd * t2) + (z * wn / wd) * sin(wd * t2));
u = step_metrics(t2, y2);
expected_os = 100 * exp(-pi * z / sqrt(1 - z^2));
expected_peak = pi / wd;
assert(abs(u.overshoot_pct - expected_os) < 0.2, 'underdamped overshoot');
assert(abs(u.peak_time - expected_peak) < 0.02, 'underdamped peak time');
assert(~u.monotonic && u.settled, 'underdamped flags');
checks = checks + 1;

out = evalc('ms = stepmetrics(fullfile(here, ''sample'', ''step_sample.csv''));');
assert(~isempty(strfind(out, 'Overshoot (%)')), 'scorecard heading printed');
assert(isfinite(ms.rise_time) && ms.overshoot_pct > 5, 'sample capture metrics');
checks = checks + 1;
fprintf('ok - %d checks\n', checks);
end
