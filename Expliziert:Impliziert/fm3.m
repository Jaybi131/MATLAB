function [dy_A, b] = fm3(t, y)
% mathematische Anwendung, Variante 3

A = [0.999, -1.999,  0,  0;
     1,     -2,      0,  0;
     0,      0,     -2,  0;
     0,      0,      0, -2];

b = [0.999 * (sin(t) + cos(t));
     2 * cos(t);
     0;
     0];

if nargout == 2
    dy_A = A;
else
    dy_A = A * y + b;
end
end