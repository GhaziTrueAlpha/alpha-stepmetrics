function m = stepmetrics(csvfile)
%STEPMETRICS Load a two-column step-response CSV and print a metric scorecard.
if nargin < 1, csvfile = 'sample/step_sample.csv'; end
raw = dlmread(csvfile, ',', 1, 0);
if size(raw, 2) < 2, error('stepmetrics:columns', 'CSV needs time and response columns'); end
m = step_metrics(raw(:, 1), raw(:, 2));
lines = format_step_report(m);
fprintf('%s\n', lines{:});
end
