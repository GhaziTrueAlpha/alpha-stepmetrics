function m = step_metrics(t, y, opts)
%STEP_METRICS Extract baseline, final-value and amplitude from a step response.
if nargin < 3 || isempty(opts), opts = struct(); end
if ~isfield(opts, 'plateau'), opts.plateau = 0.10; end
t = double(t(:)); y = double(y(:)); n = numel(t);
if n ~= numel(y), error('step_metrics:size', 't and y must have equal length'); end
if n < 6, error('step_metrics:short', 'need at least 6 samples'); end
if any(~isfinite(t)) || any(~isfinite(y)), error('step_metrics:nonfinite', 't and y must be finite'); end
if any(diff(t) <= 0), error('step_metrics:time', 't must be strictly increasing'); end
nPlateau = max(2, round(opts.plateau * n));
y0 = y(1);
yf = median(y(end - nPlateau + 1:end));
amp = yf - y0;
if abs(amp) <= 1e-12 * max(1, max(abs(y)))
  error('step_metrics:flat', 'response amplitude is zero');
end
m = struct('n', n, 'y0', y0, 'yf', yf, 'amp', amp);
end
