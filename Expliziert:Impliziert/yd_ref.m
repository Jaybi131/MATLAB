function [y] = yd_ref(t)
% analytische Lösung der Dahlquistschen Testgleichung
y0 = 1;
lambda = -10;
y = y0 * exp(lambda * t);
end