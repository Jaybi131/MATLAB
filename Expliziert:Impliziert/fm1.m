function [dy_A, b] = fm1(t, y)
% mathematische Anwendung, Variante 1

A = [-2,  1,  0,  0;
      1, -2,  0,  0;
      0,  0, -2,  0;
      0,  0,  0, -2];

b = [-2 * (sin(t) + cos(t));
      2 * cos(t);
      0;
      0];

if nargout == 2
    dy_A = A;
else
    dy_A = A * y + b;
end
end