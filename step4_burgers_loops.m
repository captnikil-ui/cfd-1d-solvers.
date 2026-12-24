% Step 4 (loop version, follows the lecture slides): 1D Burgers' equation
% du/dt + u*du/dx = vis * d2u/dx2, periodic boundary u(0) = u(2*pi)

clear; clc; close all;

%% Parameters (from the slide)
nx  = 20;
nt  = 50;
dt  = 0.01;
vis = 0.1;
dx  = 2*pi / (nx - 1);        % domain is 0 to 2*pi (the slide's 2/(nx-1) is a typo)

%% Grid and neighbor lookups (the "ring")
x   = zeros(1, nx);
u   = zeros(1, nx);
ua  = zeros(1, nx);
ip1 = zeros(1, nx);
im1 = zeros(1, nx);
for i = 1:nx
    ip1(i) = i + 1;
    im1(i) = i - 1;
    x(i)   = (i - 1) * dx;
end
ip1(nx) = 1;                  % right neighbor of the last point is point 1
im1(1)  = nx;                 % left neighbor of point 1 is the last point

%% Initial condition
for i = 1:nx
    phi  = exp( -x(i)^2/4/vis ) + exp( -(x(i)-2*pi)^2/4/vis );
    dphi = -0.5/vis*x(i)*exp( -x(i)^2/4/vis ) ...
           -0.5/vis*(x(i)-2*pi)*exp( -(x(i)-2*pi)^2/4/vis );
    u(i) = -2*vis*dphi/phi + 4;
end
u0 = u;

%% Time loop (the solver)
for it = 1:nt
    un = u;
    for i = 1:nx
        u(i) = un(i) - un(i)*dt/dx*( un(i) - un(im1(i)) ) ...
             + vis*dt/dx^2*( un(ip1(i)) - 2*un(i) + un(im1(i)) );
    end
end

%% Exact solution at the final time (the answer key)
t = nt * dt;
for i = 1:nx
    phi  = exp( -(x(i)-4*t)^2/4/vis/(t+1) ) ...
         + exp( -(x(i)-4*t-2*pi)^2/4/vis/(t+1) );
    dphi = -0.5/vis/(t+1)*(x(i)-4*t)*exp( -(x(i)-4*t)^2/4/vis/(t+1) ) ...
           -0.5/vis/(t+1)*(x(i)-4*t-2*pi)*exp( -(x(i)-4*t-2*pi)^2/4/vis/(t+1) );
    ua(i) = -2*vis*dphi/phi + 4;
end

%% Plot
figure;
plot(x, u0, 'k--', 'LineWidth', 1.5); hold on;
plot(x, ua, 'b-',  'LineWidth', 1.5);
plot(x, u,  'ro',  'LineWidth', 1.5);
xlabel('x'); ylabel('u');
legend('Initial (t = 0)', sprintf('Exact (t = %.2f)', t), ...
       sprintf('Numerical (t = %.2f)', t), 'Location', 'best');
title('1D Burgers'' Equation (loop version)');
grid on;
