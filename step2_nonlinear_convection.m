% Step 2: 1D nonlinear convection  ->  du/dt + u*du/dx = 0
% Same as Step 1, except the wave speed is u itself instead of a constant c.
% Method: forward Euler in time, backward difference in space

clear; clc; close all;

%% Parameters
nx = 41;                 % number of grid points
nt = 25;                 % number of time steps
L  = 2;                  % domain length (x from 0 to 2)
dx = L / (nx - 1);       % grid spacing
dt = 0.02;               % time step size

%% Grid and initial condition 
x = linspace(0, L, nx);
u = ones(1, nx);
u(x >= 0.5 & x <= 1) = 2;
u0 = u;

% The fastest speed is max(u) = 2, so that sets the CFL number
fprintf('Max CFL number = %.3f (keep at or below 1)\n', max(u)*dt/dx);

%% Time loop
for n = 1:nt
    un = u;
    for i = 2:nx
        u(i) = un(i) - un(i) * dt/dx * (un(i) - un(i-1));   
    end
end

%% Plot
figure;
plot(x, u0, 'k--', 'LineWidth', 1.5); hold on;
plot(x, u,  'r-',  'LineWidth', 1.5);
xlabel('x'); ylabel('u');
legend('Initial (t = 0)', sprintf('After %d steps (t = %.3f)', nt, nt*dt));
title('1D Nonlinear Convection');
grid on;
