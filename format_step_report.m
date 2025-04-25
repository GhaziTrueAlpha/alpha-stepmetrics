function lines = format_step_report(m)
%FORMAT_STEP_REPORT Render step metrics as a fixed-width text table.
if nargin < 1 || ~isstruct(m) || ~isscalar(m)
  error('format_step_report:input', 'metric struct required');
end
rows = {
  'Initial value', sprintf('%.4g', m.y0);
  'Final value', sprintf('%.4g', m.yf);
  'Amplitude', sprintf('%.4g', m.amp);
  'Rise time (10-90%)', sprintf('%.4g', m.rise_time);
  'Delay time (50%)', sprintf('%.4g', m.delay_time);
  'Overshoot (%)', sprintf('%.3f', m.overshoot_pct);
  'Peak time', sprintf('%.4g', m.peak_time);
  'Settling time', sprintf('%.4g', m.settling_time);
  'Steady ripple (%)', sprintf('%.3f', m.steady_ripple_pct);
  'Monotonic', yesno(m.monotonic);
  'Settled', yesno(m.settled)
};
lines = cell(1, size(rows, 1));
for k = 1:size(rows, 1)
  lines{k} = sprintf('%-22s %s', rows{k, 1}, rows{k, 2});
end
end

function s = yesno(tf)
if tf
  s = 'yes';
else
  s = 'no';
end
end
