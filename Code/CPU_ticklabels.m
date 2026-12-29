function CPU_ticklabels(whichAxis, ticks, stride, retract, digits)
%CPU_TICKLABELS Label every stride-th tick without an external helper.
labels = strings(size(ticks));
first = 1;
if strcmpi(retract,'T'), first = 2; end
ids = first:stride:numel(ticks);
values = ticks(ids);
if nargin >= 5, values = round(values,digits); end
labels(ids) = string(values);
if strcmpi(whichAxis,'x')
    xticklabels(labels);
else
    yticklabels(labels);
end
end
