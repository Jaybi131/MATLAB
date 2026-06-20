function [x_hist, y_hist, z_hist] = gradientenverfahren(x, y, fn, max_iter, abs_tol, sigma)

x_hist = x;
y_hist = y;
z_hist = fn(x, y);

for iter = 1:max_iter

    % Aktuelle Position
    x_current = x_hist(end);
    y_current = y_hist(end);

    % Numerischen Gradienten berechnen
    [dx, dy] = num_gradient(x_current, y_current, fn, 1e-7);

    % Norm des Gradienten berechnen
    grad_norm = norm([dx, dy]);

    % Abbruchbedingung
    if grad_norm < abs_tol
        break;
    end

    % Schritt in Richtung des negativen Gradienten
    x_new = x_current - sigma * dx;
    y_new = y_current - sigma * dy;
    z_new = fn(x_new, y_new);

    % Neue Werte speichern
    x_hist(end + 1) = x_new;
    y_hist(end + 1) = y_new;
    z_hist(end + 1) = z_new;

end

end