

clear; clc; close all;

%% Parameters
nx = 101;                % number of grid points
nt = 25;                 % number of time steps
c  = 1;                  % wave speed
L  = 2;                  % domain length (x from 0 to 2)
dx = L / (nx - 1);       % grid spacing
dt = 0.025;              % time step size

CFL = c * dt / dx;       % must be <= 1 for this scheme to stay stable
fprintf('CFL number = %.3f\n', CFL);

%% Grid and initial condition (a "hat" / square wave)
x = linspace(0, L, nx);
u = ones(1, nx);
u(x >= 0.5 & x <= 1) = 2;     % u = 2 between x = 0.5 and 1, else u = 1
u0 = u;                       % keep a copy to plot later

%% Time loop
for n = 1:nt
    un = u;                           
    for i = 2:nx
        u(i) = un(i) - c * dt/dx * (un(i) - un(i-1));
    end
end

%% Plot
figure;
plot(x, u0, 'k--', 'LineWidth', 1.5); hold on;
plot(x, u,  'r-',  'LineWidth', 1.5);
xlabel('x'); ylabel('u');
legend('Initial (t = 0)', sprintf('After %d steps (t = %.3f)', nt, nt*dt));
title('1D Linear Convection');
grid on;
