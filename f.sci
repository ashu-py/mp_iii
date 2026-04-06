// 1. Define the derivative function
// In Scilab: ydot = f(x, y)
function ydot = f(x, y)
    ydot = exp(-x);
endfunction

// 2. Define Initial Conditions
y0 = 0;   // y is 0
x0 = 0;   // at x = 0

// 3. Define the points where we want the solution
x = 0:0.1:5;

// 4. Solve using the 'ode' command
// Syntax: y = ode(y0, x0, x, f)
y_sol = ode(y0, x0, x, f);

// 5. Visualization
clf();
plot(x, y_sol, "ro-");
xtitle("Numerical Solution of dy/dx = exp(-x) using ode()", "x", "y");
xgrid();
