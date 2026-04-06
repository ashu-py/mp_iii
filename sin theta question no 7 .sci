// 1. Define the range of theta (0 to 2*pi) with N points
N = 100;
theta = linspace(0, 2*%pi, N); // %pi is the Scilab constant for Pi

// 2. Evaluate the function
y = sin(theta);

// 3. Plotting the result
clf(); // Clear any previous figures
plot(theta, y, 'b-', 'LineWidth', 2);
xgrid();
xtitle("Evaluation of sin(theta)", "Theta (radians)", "sin(theta)");

// 4. Display specific value (e.g., at pi/4)
val_exact = sin(%pi/4);
disp("Value at pi/4: " + string(val_exact));
