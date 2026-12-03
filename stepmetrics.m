function m = stepmetrics(csvfile, opts)
%STEPMETRICS Load a two-column step-response CSV and print a metric scorecard.
%   stepmetrics() uses sample/step_sample.csv; stepmetrics(file, opts) forwards opts.
if nargin < 1 || isempty(csvfile)
  csvfile = fullfile(fileparts(mfilename('fullpath')), 'sample', 'step_sample.csv');
end
if nargin < 2 || isempty(opts)
  opts = struct();
end
if ~ischar(csvfile) || exist(csvfile, 'file') ~= 2
  error('stepmetrics:file', 'CSV file not found: %s', char(csvfile));
end
raw = dlmread(csvfile, ',', 1, 0);
if isempty(raw) || size(raw, 2) < 2
  error('stepmetrics:columns', 'CSV needs time and response columns');
end
m = step_metrics(raw(:, 1), raw(:, 2), opts);
lines = format_step_report(m);
fprintf('%s\n', lines{:});
end
