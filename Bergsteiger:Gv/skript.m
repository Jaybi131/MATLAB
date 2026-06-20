%% Parameter setzen
x_start1 = 8;      % Startpunkt 1, x-Koordinate
y_start1 = 6;      % Startpunkt 1, y-Koordinate

x_start2 = -4.5;   % Startpunkt 2, x-Koordinate
y_start2 = 0.5;    % Startpunkt 2, y-Koordinate

h = 1e-2;          % Schrittweite beim Bergsteigeralgorithmus
max_iter = 4000;   % Maximale Anzahl Iterationen
abs_tol = 1e-4;    % Toleranz für Norm des Gradienten. Wenn kleiner, Abbruch!
sigma = 1e-1;      % Skalierungsfaktor für Gradientenverfahren

fstr = ['Bei Startpunkt (%g, %g) findet %s ein Minimum bei\n', ...
        'x = %f, y = %f, z = %f mit %d Iterationen.\n'];
str_berg = 'der Bergsteigeralgorithmus';
str_grad = 'das Gradientenabstiegsverfahren';

%% Surface Plot

% Vektoren für x und y im Bereich [-10, 10]
x = -10:0.1:10;
y = -10:0.1:10;

% Gitter erzeugen
[X, Y] = meshgrid(x, y);

% Funktionswerte auf dem Gitter berechnen
Z = fun_f(X, Y);

figure();
surf(X, Y, Z, 'EdgeColor',[0.5, 0.5, 0.5]);
xlabel('x'); ylabel('y'); zlabel('z');
hold on;

%% Bergsteigeralgorithmus
fprintf('\nBergsteigeralgorithmus:\n')

% Startpunkt 1
[x_hist, y_hist, z_hist] = bergsteiger(x_start1, y_start1, @fun_f, max_iter, h);
fprintf(fstr, x_hist(1), y_hist(1), str_berg, x_hist(end), y_hist(end), z_hist(end), length(x_hist));
plot3(x_hist, y_hist, z_hist, 'y-*')

% Startpunkt 2
[x_hist, y_hist, z_hist] = bergsteiger(x_start2, y_start2, @fun_f, max_iter, h);
fprintf(fstr, x_hist(1), y_hist(1), str_berg, x_hist(end), y_hist(end), z_hist(end), length(x_hist));
plot3(x_hist, y_hist, z_hist, 'y-*')

%% Gradientenabstiegsverfahren
fprintf('\nGradientenabstiegsverfahren:\n')

% Startpunkt 1
[x_hist, y_hist, z_hist] = gradientenverfahren(x_start1, y_start1, @fun_f, max_iter, abs_tol, sigma);
fprintf(fstr, x_hist(1), y_hist(1), str_grad, x_hist(end), y_hist(end), z_hist(end), length(x_hist));
plot3(x_hist, y_hist, z_hist, 'b-o')

% Startpunkt 2
[x_hist, y_hist, z_hist] = gradientenverfahren(x_start2, y_start2, @fun_f, max_iter, abs_tol, sigma);
fprintf(fstr, x_hist(1), y_hist(1), str_grad, x_hist(end), y_hist(end), z_hist(end), length(x_hist));
plot3(x_hist, y_hist, z_hist, 'b-o')