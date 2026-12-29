function [t, v] = getsig(x)
% returns time and values for struct, timeseries, or plain array data
if isstruct(x)
    t = x.time(:);   v = x.signals.values(:);
elseif isa(x,'timeseries')
    t = x.Time(:);   v = x.Data(:);
elseif isnumeric(x)
    v = x(:);        t = (0:numel(v)-1)' * 1e-4;   % To Workspace sample time
else
    error('Unknown data format: %s', class(x));
end
end
