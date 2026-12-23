nxs=[20 41 101 201]
avg=[0.406 0.260 0.157 0.099]
plot(nxs, avg, 'o-', 'LineWidth', 1.5);
xlabel("Number of grid points(nx");
ylabel("Average error");
title("Grid refinement: Burger''s equation");
grid on;
