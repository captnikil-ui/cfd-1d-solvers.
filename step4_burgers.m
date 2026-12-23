% Step 4: 1D Burgers' equation  ->  du/dt + u*du/dx = vis * d2u/dx2
% Method: forward Euler in time, backward difference for the wave term,
%         central difference for the smoothing (diffusion) term.
% Boundary condition: periodic, u(0) = u(2*pi)
% Compared against the exact (analytical) solution.

clear; clc; close all;

%% Parameters 
nx  = 101;           % number of grid points
nt  = 500;           % number of time steps
dt  = 0.001;         % time step
vis = 0.1;          % viscosity
dx  = 2*pi / (nx - 1);   % domain is 0 to 2*pi

%% Grid and periodic neighbor lookups
x   = zeros(1, nx);
ip1 = zeros(1, nx);      % "i plus 1"  (right neighbor)
im1 = zeros(1, nx);      % "i minus 1" (left neighbor)
for i = 1:nx
    ip1(i) = i + 1;
    im1(i) = i - 1;
    x(i)   = (i - 1) * dx;
end
ip1(nx) = 1;             % right neighbor of the last point wraps to point 1
im1(1)  = nx;            % left neighbor of point 1 wraps to the last point

%% Initial condition (the exact solution evaluated at t = 0)
u  = burgers_exact(x, 0, vis);
u0 = u;

fprintf('Max wave CFL      = %.3f (keep below 1)\n', max(u)*dt/dx);
fprintf('Diffusion number  = %.3f (keep below 0.5)\n', vis*dt/dx^2);

%% Time loop
for it = 1:nt
    un = u;                             
    for i = 1:nx
        u(i) = un(i) - un(i)*dt/dx * ( un(i) - un(im1(i)) ) ...
             + vis*dt/dx^2 * ( un(ip1(i)) - 2*un(i) + un(im1(i)) );
    end
end

%% Exact solution at the final time, for comparison
t_final = nt * dt;
ua = burgers_exact(x, t_final, vis);

%% Plot
figure;
plot(x, u0, 'k--', 'LineWidth', 1.5); hold on;
plot(x, ua, 'b-',  'LineWidth', 1.5);
plot(x, u,  'ro',  'LineWidth', 1.5, 'MarkerSize', 6);
xlabel('x'); ylabel('u');
legend('Initial (t = 0)', sprintf('Exact (t = %.2f)', t_final), ...
       sprintf('Numerical (t = %.2f)', t_final), 'Location', 'best');
title('1D Burgers'' Equation');
grid on;

%% Exact solution as a function
function ua = burgers_exact(x, t, vis)
    a   = 4 * vis * (t + 1);
    p1  = exp( -(x - 4*t).^2 ./ a );
    p2  = exp( -(x - 4*t - 2*pi).^2 ./ a );
    phi = p1 + p2;
    dphi = -(x - 4*t)          ./ (2*vis*(t+1)) .* p1 ...
           -(x - 4*t - 2*pi)   ./ (2*vis*(t+1)) .* p2;
    ua  = -2*vis*dphi ./ phi + 4;
end
err= max(abs(u-ua));
err_avg=mean(abs(u-ua));
fprintf('nx=%d, error=%.4f\n', nx, err);
fprintf('average error=%.3f\n', err_avg)