function [y] = ym_ref(t)
% analytische Lösung der mathematischen Anwendung

t = t(:);

y = exp(-t) .* [2, 2, 2, 2] + ...
    [-sin(t), cos(t), zeros(size(t)), zeros(size(t))];

end