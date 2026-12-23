% Step 3 (loop version, follows the lecture pseudocode): 1D diffusion
% du/dt = vis * d2u/dx2

clear; clc; close all;

%% Parameters 
nx  = 20;
nt  = 50;
dt  = 0.01;
vis = 0.1;
dx  = 2 / (nx - 1);

%% Grid and initial condition
x = zeros(1, nx);
u = zeros(1, nx);
for i = 1:nx
    x(i) = (i - 1) * dx;              
    if x(i) >= 0.5 && x(i) <= 1       % MATLAB needs && here, not 0.5 <= x <= 1
        u(i) = 2;
    else
        u(i) = 1;
    end
end
u0 = u;

%% Time loop
for it = 1:nt
    un = u;
    for i = 2:nx-1
        u(i) = un(i) + vis*dt/dx/dx * ( un(i+1) - 2*un(i) + un(i-1) );
    end
end

%% Plot
figure;
plot(x, u0, 'k--o', 'LineWidth', 1.5); hold on;
plot(x, u,  'b-o',  'LineWidth', 1.5);
xlabel('x'); ylabel('u');
legend('Initial (t = 0)', sprintf('After %d steps (t = %.2f)', nt, nt*dt));
title('1D Diffusion (loop version)');
grid on;
