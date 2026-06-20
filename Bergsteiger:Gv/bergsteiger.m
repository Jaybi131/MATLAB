function [x_hist, y_hist, z_hist] = bergsteiger(x, y, fn, max_iter, h)
x_hist = x; y_hist = y; z_hist = fn(x, y);
for iter = 1:max_iter;
    % Aktuelle Position
    x_current = x_hist(end);
    y_current = y_hist(end);
    z_current = z_hist(end);

    % Probepunkte um die aktuelle Position
    x_candidates = [ ...
        x_current, ...  %(x, y)
        x_current + h, ...  %(x + h, y)
        x_current - h, ...  %(x - h, y)
        x_current, ...      %(x, y + h)
        x_current, ...      %(x, y - h)
        x_current + h, ...  %(x + h, y + h)
        x_current + h, ...  %(x + h, y - h)
        x_current - h, ...  %(x - h, y + h)
        x_current - h ...   %(x - h, y - h)
    ];

    y_candidates = [ ...
        y_current, ...
        y_current, ...
        y_current, ...
        y_current + h, ...
        y_current - h, ...
        y_current + h, ...
        y_current - h, ...
        y_current + h, ...
        y_current - h ...
    ];

    % Funktionswerte der Probepunkte berechnen
    z_candidates = arrayfun(@(a, b) fn(a, b), x_candidates, y_candidates);

     % Besten Kandidaten suchen
    [z_new, idx] = min(z_candidates);

    x_new = x_candidates(idx);
    y_new = y_candidates(idx);

    % Wenn keine Verbesserung gefunden wurde, abbrechen
    if z_new >= z_current
        break;
    end
    % Neue Position speichern
    x_hist(end+1) = x_new;
    y_hist(end+1) = y_new;
    z_hist(end+1) = z_new;

end

% FIXME: Bergsteigeralgorithmus implementieren
end
