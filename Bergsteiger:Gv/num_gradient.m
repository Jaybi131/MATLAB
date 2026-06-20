function [dx, dy] = num_gradient(x, y, fn, h)
dx = (fn(x + h, y) - fn(x - h, y)) / (2 * h); % FIXME: Partielle Ableitung nach x implementieren (Differenzenquotient)
dy = (fn(x, y + h) - fn(x, y - h)) / (2 * h); % FIXME: Partielle Ableitung nach y implementieren (Differenzenquotient)
end
