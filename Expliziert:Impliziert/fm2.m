function [dy_A, b] = fm2(t, y)
% mathematische Anwendung, Variante 2

A = [-500, 499,  0,  0;
        1,  -2,  0,  0;
        0,   0, -2,  0;
        0,   0,  0, -2];

b = [-500 * (sin(t) + cos(t));
        2 * cos(t);
        0;
        0];

if nargout == 2
    dy_A = A;
else
    dy_A = A * y + b;
end
end