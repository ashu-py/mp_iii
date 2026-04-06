// 1. Define the function: dy/dx = x^2 - exp(-x)*y
function ydot = f(x, y)
    ydot = x^2 - exp(-x)*y;
endfunction

// 2. Initial Conditions
y0 = 0;   // Based on your previous requirement y=0 
x0 = 0;   // at x=0

// 3. Define the x range for the solution
x_vals = 0:0.1:10;

// 4. Solve using the numerical solver
y_sol = ode(y0, x0, x_vals, f);

// 5. Visualization
clf();
plot(x_vals, y_sol, "b-", "linewidth", 2);
xtitle("Numerical Solution: dy/dx + exp(-x)y = x^2", "x", "y(x)");
xgrid();
