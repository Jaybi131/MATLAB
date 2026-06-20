function [dy_A, b] = fd(t, y)
fprintf('DEBUG: In Funktion fd: t = %.2f\n', t)

% Dahlquistsche Testgleichung
lambda = -10;
b = 0;

if nargout == 2
    dy_A = lambda;
else
    dy_A = lambda * y + b;
end
end