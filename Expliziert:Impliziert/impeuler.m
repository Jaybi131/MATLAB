function [thist, yhist] = impeuler(fn, ystart, tstart, tstop, delta_t)
thist = tstart:delta_t:tstop;
yhist = ystart(:);

% implizites Eulerverfahren
for n = 1:length(thist)-1
    t_new = thist(n+1);
    y_old = yhist(:, n);

    [A, b] = fn(t_new, y_old);

    E = eye(length(y_old));

    y_new = (E - delta_t * A) \ (y_old + delta_t * b);

    yhist(:, end+1) = y_new;
end

thist = thist';
yhist = yhist';
end