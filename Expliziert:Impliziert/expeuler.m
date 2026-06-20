function [thist, yhist] = expeuler(fn, ystart, tstart, tstop, delta_t)
thist = tstart:delta_t:tstop;
yhist = ystart(:);

% explizites Eulerverfahren
for n = 1:length(thist)-1
    t_old = thist(n);
    y_old = yhist(:, n);

    y_new = y_old + delta_t * fn(t_old, y_old);

    yhist(:, end+1) = y_new;
end

thist = thist';
yhist = yhist';
end