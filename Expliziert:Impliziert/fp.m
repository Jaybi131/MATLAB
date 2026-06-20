function [dy_A, b] = fp(t, y)
% physikalische Anwendung

L1 = 0.1;
L2 = 0.1;
C  = 0.001;
R  = 1;

uq  = sin(t^2);
duq = 2 * t * cos(t^2);

A = [0,              1,          0;
    -1/(L1*C),       0,          1/(L1*C);
     0,             -L1/L2,     -R/L2];

b = [0;
     (1/L1) * duq;
     (1/L2) * uq];

if nargout == 2
    dy_A = A;
else
    dy_A = A * y + b;
end
end