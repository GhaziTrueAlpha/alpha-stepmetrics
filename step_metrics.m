function m = step_metrics(t, y, opts)
%STEP_METRICS Extract timing, overshoot, settling and ripple metrics.
if nargin < 3 || isempty(opts), opts = struct(); end
if ~isfield(opts, 'plateau'), opts.plateau = 0.10; end
if ~isfield(opts, 'tol'), opts.tol = 0.02; end
if opts.plateau <= 0 || opts.plateau >= 0.5, error('step_metrics:opts', 'plateau must be in (0, 0.5)'); end
if opts.tol <= 0 || opts.tol >= 1, error('step_metrics:opts', 'tol must be in (0, 1)'); end
t = double(t(:)); y = double(y(:)); n = numel(t);
if n ~= numel(y), error('step_metrics:size', 't and y must have equal length'); end
if n < 6, error('step_metrics:short', 'need at least 6 samples'); end
if any(~isfinite(t)) || any(~isfinite(y)), error('step_metrics:nonfinite', 't and y must be finite'); end
if any(diff(t) <= 0), error('step_metrics:time', 't must be strictly increasing'); end
nPlateau = min(floor((n - 1) / 2), max(2, round(opts.plateau * n)));
y0 = y(1);
yf = median(y(end - nPlateau + 1:end));
amp = yf - y0;
if abs(amp) <= 1e-12 * max(1, max(abs(y)))
  error('step_metrics:flat', 'response amplitude is zero');
end
s = (y - y0) / amp;
dev = (y - yf) / amp;
m = struct('n', n, 'y0', y0, 'yf', yf, 'amp', amp, 'peak', max(y));
m.t10 = first_crossing(t, s, 0.10);
m.t50 = first_crossing(t, s, 0.50);
m.t90 = first_crossing(t, s, 0.90);
m.rise_time = m.t90 - m.t10;
m.delay_time = m.t50 - t(1);
[m.peak_dev, ipk] = max(dev);
m.peak_dev = max(0, m.peak_dev);
m.overshoot_pct = 100 * m.peak_dev;
m.peak_time = t(ipk);
outside = find(abs(dev) > opts.tol);
if isempty(outside)
  m.settling_time = 0;
elseif outside(end) == n
  m.settling_time = NaN;
else
  m.settling_time = t(outside(end) + 1) - t(1);
end
m.settled = isfinite(m.settling_time);
tail = dev(end - nPlateau + 1:end);
m.steady_ripple_pct = 100 * (max(tail) - min(tail));
m.monotonic = all(diff(y) .* sign(amp) >= -1e-12);
end

function tc = first_crossing(t, s, level)
idx = find(s >= level, 1, 'first');
if isempty(idx), tc = NaN; return; end
if idx == 1, tc = t(1); return; end
a = s(idx - 1); b = s(idx);
if b == a
  tc = t(idx);
else
  tc = t(idx - 1) + (level - a) * (t(idx) - t(idx - 1)) / (b - a);
end
end
