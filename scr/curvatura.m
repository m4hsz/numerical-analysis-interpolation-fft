function [k, kmax, tmax] = curvatura(yv, tt)
dy  = gradient(yv, tt);        % y'(t)
ddy = gradient(dy, tt);        % y''(t)
k   = (2 * abs(ddy)) ./ ((4 + dy.^2).^(3/2));
[kmax, idx] = max(k);
tmax = tt(idx);
end

