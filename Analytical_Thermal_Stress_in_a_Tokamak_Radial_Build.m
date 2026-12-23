% 1-D radial build + analytical thermal stress (no toolboxes)
clear; clc; close all;

% ----- Layers (thickness [m], name) -----
layers = {
    0.015, 'First wall';
    0.60,  'Blanket';
    0.40,  'Shield';
    0.10,  'Thermal intercept';
    0.50,  'Magnet region';
};
nL = size(layers,1);
thick = cell2mat(layers(:,1));

% Material properties: E [Pa], alpha [1/K], nu, T_ref [K]
% (representative values)
props = [
    200e9, 12e-6, 0.30, 300;   % First wall (steel-like)
    150e9, 12e-6, 0.30, 300;   % Blanket structure
    180e9, 11e-6, 0.30, 300;   % Shield
     70e9, 17e-6, 0.33, 300;   % Intercept (Al-like)
    200e9, 12e-6, 0.30, 300;   % Magnet case
];

% ----- Build radial coordinate -----
dx = 0.005;
x = 0;
for i = 1:nL
    n = max(3, round(thick(i)/dx));
    xi = linspace(0, thick(i), n);
    x = [x, x(end)+xi(2:end)];
end
% layer index for each node
id = zeros(size(x));
xpos = 0;
for i = 1:nL
    id(x >= xpos & x <= xpos+thick(i)+1e-8) = i;
    xpos = xpos + thick(i);
end
id(id==0) = nL;

% ----- Approximate temperature profile (matches your last plot shape) -----
T = 300*ones(size(x));
% First wall peak
T(x<0.03) = 780 - 150*(x(x<0.03)/0.03);
% Blanket ~630 K
T(id==2) = 630;
% Shield ~420 K
T(id==3) = 420;
% Intercept drop to ~80 K
mask = id==4;
T(mask) = 80 + 340*exp(-(x(mask)-min(x(mask)))/0.03);
% Magnet region -> 20 K
mask = id==5;
T(mask) = 20 + 60*exp(-(x(mask)-min(x(mask)))/0.15);

% ----- Thermal stress (fully constrained) -----
sigma = zeros(size(x));   % Pa
for i = 1:length(x)
    L = id(i);
    E = props(L,1); alpha = props(L,2); nu = props(L,3); Tref = props(L,4);
    dT = T(i) - Tref;
    sigma(i) = E*alpha*dT / (1-nu);   % positive = tension when hot
end

% ----- Plot -----
figure('Position',[100 100 950 520]);

subplot(2,1,1);
plot(x*100, T, 'b-', 'LineWidth', 2); grid on;
ylabel('Temperature [K]');
title('Radial temperature (approximate)');
xlim([0 x(end)*100]);

subplot(2,1,2);
plot(x*100, sigma/1e6, 'r-', 'LineWidth', 2); grid on;
ylabel('Thermal stress [MPa]');
xlabel('Distance from plasma face [cm]');
title('Estimated fully-constrained thermal stress   \sigma = E \alpha \Delta T / (1-\nu)');
xlim([0 x(end)*100]);

% Layer boundaries
for sp = 1:2
    subplot(2,1,sp); hold on;
    xpos = 0;
    for i = 1:nL-1
        xpos = xpos + thick(i);
        xl = xline(xpos*100, '--k', 'Alpha', 0.4);
    end
end

% Console summary
fprintf('\nLayer-wise peak |stress|:\n');
for i = 1:nL
    smax = max(abs(sigma(id==i)))/1e6;
    fprintf('  %-22s  %6.1f MPa\n', layers{i,2}, smax);
end