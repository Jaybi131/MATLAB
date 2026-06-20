%% Dahlquistsche Testfunktion

% Startwert, gibt es auch in yd_ref
yd0 = 1;

% Lösungen berechnen
delta_t = 0.1;  % probieren Sie hier verschiedene Werte aus
t0 = 0;

fprintf('DEBUG: Start expliziter Euler\n')
fprintf('DEBUG: Beim expliziten Euler muss fn(t, y) mit dem alten t aufgerufen werden, d.h.\n')
fprintf('DEBUG: der erste Funktionsaufruf von fd(t, y) muss mit t = %.2f aufgerufen werden. Bitte einmal überprüfen.\n', t0)
[t, y_exp] = expeuler(@fd, yd0, t0, 2, delta_t);
if length(t) ~= length(y_exp)
    fprintf('DEBUG: Der letzte Funktionsaufruf von fd(t, y) muss mit t = %.2f aufgerufen werden. Bitte einmal überprüfen.\n', t(end-1))
    fprintf('ERROR: Der explizite Euler hat eine falsche Anzahl an y-Werten zurückgegeben und zwar %d anstatt %d.\n', length(y_exp), length(t))
end
fprintf('\n')

fprintf('DEBUG: Start impliziter Euler\n')
fprintf('DEBUG: Beim impliziten Euler muss fn(t) mit dem neuen t aufgerufen werden, d.h.\n')
fprintf('DEBUG: der erste Funktionsaufruf von fd(t) muss mit t = %.2f aufgerufen werden. Bitte einmal überprüfen.\n', t0 + delta_t)
[t, y_imp] = impeuler(@fd, yd0, t0, 2, delta_t);
if length(t) ~= length(y_imp)
    fprintf('DEBUG: Der letzte Funktionsaufruf von fd(t) muss mit t = %.2f aufgerufen werden. Bitte einmal überprüfen.\n', t(end))
    fprintf('ERROR: Der implizite Euler hat eine falsche Anzahl an y-Werten zurückgegeben und zwar %d anstatt %d.\n', length(y_imp), length(t))
end
fprintf('\n')

y_ref = yd_ref(t);

% Plot
figure(1);
hold on
plot(t, y_exp)
plot(t, y_imp)
plot(t, y_ref)
grid on
xlabel('t')
legend(sprintf('Expl. Euler, \\Deltat = %g', delta_t), ...
       sprintf('Impl. Euler, \\Deltat = %g', delta_t), ...
       'Exakte Lösung')


%% Physikalische Anwendung

% Startwert
y0p = [0; 0; 0];

% Lösungen mit Euler-Verfahren
delta_t = 1 / 2^12;  % variieren: 1/2^7, 1/2^8, ..., 1/2^12
[t, y_exp] = expeuler(@fp, y0p, 0, 40, delta_t);
[t, y_imp] = impeuler(@fp, y0p, 0, 40, delta_t);

% Referenzlösung mit BDF-Verfahren
[A, ~] = fp(0);
options = odeset('Jacobian', A, 'BDF', 'on', 'RelTol', 1e-4, 'AbsTol', 1e-6);
[t, y_ref] = ode15s(@fp, t, y0p, options);

% Steifigkeitsquotient berechnen und ausgeben
lambda = eig(A);
realteile = abs(real(lambda));
steifigkeitsquotient = max(realteile) / min(realteile);

fprintf('\nPhysikalische Anwendung\n')
fprintf('delta_t = %g\n', delta_t)
fprintf('Eigenwerte:\n')
disp(lambda)
fprintf('Beträge der Realteile:\n')
disp(realteile)
fprintf('Steifigkeitsquotient = %g\n', steifigkeitsquotient)

% Plots
figure(2);
ax1 = subplot(3, 2, 1);
hold on
plot(t, y_exp(:, 1))
plot(t, y_exp(:, 3))
title 'y mit expl. Euler'
grid on

ax2 = subplot(3, 2, 2);
hold on
plot(t, y_exp(:, 1) - y_ref(:, 1))
plot(t, y_exp(:, 3) - y_ref(:, 3))
title 'y_err bei expl. Euler'
grid on

ax3 = subplot(3, 2, 3);
hold on
plot(t, y_imp(:, 1))
plot(t, y_imp(:, 3))
title 'y mit impl. Euler'
grid on

ax4 = subplot(3, 2, 4);
hold on
plot(t, y_imp(:, 1) - y_ref(:, 1))
plot(t, y_imp(:, 3) - y_ref(:, 3))
title 'y_err bei impl. Euler'
grid on

ax5 = subplot(3, 2, 5);
hold on
plot(t, y_ref(:, 1))
plot(t, y_ref(:, 3))
title 'y mit BDF'
grid on

linkaxes([ax1, ax2, ax3, ax4, ax5], 'x')

sgtitle(sprintf('Phys. Problem mit \\Delta t = 2^{%d}', round(log2(delta_t))))


%% Mathematische Anwendung

% Startwert
y0m = [2; 3; 2; 2];

delta_t = 1 / 2^7;  % variieren: 1/2^7, 1/2^8, 1/2^9, ...
fms = {@fm1, @fm2, @fm3};
all_axes = cell(3, 3);
figure(3);

for i = 1:3
    % Lösungen berechnen
    fm = fms{i};
    [t, y_exp] = expeuler(fm, y0m, 0, 20, delta_t);
    [t, y_imp] = impeuler(fm, y0m, 0, 20, delta_t);
    y_ref = ym_ref(t);

    % Steifigkeitsquotient berechnen und ausgeben
    [A, ~] = fm(0);
    lambda = eig(A);
    realteile = abs(real(lambda));
    steifigkeitsquotient = max(realteile) / min(realteile);

    fprintf('\nMathematische Anwendung Variante %d\n', i)
    fprintf('delta_t = %g\n', delta_t)
    fprintf('Eigenwerte:\n')
    disp(lambda)
    fprintf('Beträge der Realteile:\n')
    disp(realteile)
    fprintf('Steifigkeitsquotient = %g\n', steifigkeitsquotient)

    % Plots
    all_axes{1, i} = subplot(3, 3, 0 + i);
    hold on
    plot(t, y_exp(:, 1))
    plot(t, y_exp(:, 2))
    plot(t, y_exp(:, 3))
    title(sprintf('Variante %d\n', i))
    grid on

    all_axes{2, i} = subplot(3, 3, 3 + i);
    hold on
    plot(t, y_imp(:, 1))
    plot(t, y_imp(:, 2))
    plot(t, y_imp(:, 3))
    grid on

    all_axes{3, i} = subplot(3, 3, 6 + i);
    hold on
    plot(t, y_ref(:, 1))
    plot(t, y_ref(:, 2))
    plot(t, y_ref(:, 3))
    grid on
end

all_axes{1, 1}.YLabel.String = 'expl. Euler';
all_axes{2, 1}.YLabel.String = 'impl. Euler';
all_axes{3, 1}.YLabel.String = 'Ref. Lösung';

linkaxes([all_axes{:}], 'x')

sgtitle(sprintf('Math. Problem mit \\Delta t = 2^{%d}', round(log2(delta_t))))

%Variante 1 zeigt kein auffälliges steifes Verhalten. Das explizite und das implizite Eulerverfahren liefern bereits bei Δt = 2^-7 sinnvolle Ergebnisse.

%Variante 2 stellt offensichtlich ein steifes bzw. stabilitätskritisches Problem dar. 
% Bei Δt = 2^-7 wird das explizite Eulerverfahren instabil und die Lösung wächst numerisch sehr stark an. 
% Das implizite Eulerverfahren bleibt stabil. Ab ungefähr Δt = 2^-8 tritt dieses Problem nicht mehr stark auf.

%Variante 3 besitzt zwar einen großen Steifigkeitsquotienten, wirkt in den Plots aber nicht so problematisch wie Variante 2. 
% Der große Quotient entsteht hier durch einen sehr kleinen Eigenwert. Deshalb explodiert das explizite Eulerverfahren bei Δt = 2^-7 nicht.

%Je größer der Steifigkeitsquotient ist, desto steifer ist das Differentialgleichungssystem. 
% Das bedeutet, dass schnelle und langsame Anteile gleichzeitig vorkommen. 
% Für das explizite Eulerverfahren wird dann meist eine sehr kleine Schrittweite benötigt, um stabil zu bleiben. 
% Das implizite Eulerverfahren ist bei großen Steifigkeitsquotienten robuster.