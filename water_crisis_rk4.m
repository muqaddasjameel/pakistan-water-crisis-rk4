% =========================================================================
%  Modeling Pakistan's Water Crisis: A Coupled Numerical Analysis using RK4
%  Authors: Muqaddas Jameel (first author), Ayesha Eman
%  Department of Mathematics, Quaid-i-Azam University, Islamabad (Dec 2025)
%
%  Coupled ODE model:
%     dP/dt = r*P                 (population growth)
%     dW/dt = R - c*P - s*W       (available water)
%  Solved with the fourth-order Runge-Kutta (RK4) method.
%  Output: per-capita water availability q = W/P and the year in which it
%  falls to the absolute scarcity threshold of 500 m^3 per person.
% =========================================================================

clear; clc; close all;

%% 1. Model parameters
r = 0.015;      % population growth rate (per year)
R = 250e9;      % annual renewable water inflow (m^3/year)
s = 0.005;      % loss rate of available water (per year)
c = 950;        % water use per person (m^3/person/year)

%% 2. Time grid and initial conditions
h = 0.1;                    % step size (years)
t = 2025:h:2050;            % time span
U = zeros(2, length(t));    % U(1,:) = population, U(2,:) = water
U(:,1) = [255.2e6; 250e9];  % initial population and water (2025)

%% 3. Coupled ODE system
f = @(u) [ r * u(1);                      % dP/dt
           R - c * u(1) - s * u(2) ];     % dW/dt

%% 4. RK4 integration
for i = 1:(length(t) - 1)
    k1 = h * f(U(:,i));
    k2 = h * f(U(:,i) + k1/2);
    k3 = h * f(U(:,i) + k2/2);
    k4 = h * f(U(:,i) + k3);
    U(:,i+1) = U(:,i) + (k1 + 2*k2 + 2*k3 + k4) / 6;
end

%% 5. Per-capita water availability (m^3/person)
q = U(2,:) ./ U(1,:);

%% 6. Year of absolute scarcity (q <= 500 m^3/person)
idx = find(q <= 500, 1);
if isempty(idx)
    fprintf('Absolute scarcity is not reached before %d.\n', t(end));
    scarcity_year = NaN;
else
    scarcity_year = t(idx);
    fprintf('Absolute scarcity year = %d\n', round(scarcity_year));
end

%% 7. Dual-axis plot
figure;
yyaxis left
plot(t, q, 'b-', 'LineWidth', 2); hold on;
yline(500, 'r--', 'Absolute scarcity (500 m^3)', 'LineWidth', 1.5);
if ~isnan(scarcity_year)
    plot(scarcity_year, 500, 'ko', 'MarkerFaceColor', 'r', 'MarkerSize', 8);
end
ylabel('Water availability (m^3/capita)');
ylim([0 1000]);
grid on;

yyaxis right
plot(t, U(1,:) / 1e6, 'Color', [0 0.5 0], 'LineWidth', 2);
ylabel('Population (millions)');

xlabel('Year');
title('Pakistan Water Resources: Population vs. Availability (2025-2050)');

saveas(gcf, 'water_crisis_plot.png');
