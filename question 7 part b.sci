// 1. Parameters
nu = 0;       // Order of the Bessel function (J0)
N = 10;       // Number of known data points (coarse grid)
x_data = linspace(0, 10, N);

// 2. Calculate Bessel function at known points
// besselj(nu, x) computes Bessel function of first kind
y_data = besselj(nu, x_data);

// 3. Define the intermediate point to find
x_query = 4.5; // A point somewhere in the middle

// 4. Perform Interpolation
// Step A: Compute spline derivatives
d = splin(x_data, y_data);
// Step B: Evaluate at the query point using the derivatives
y_interp = interp(x_query, x_data, y_data, d);

// 5. Compare with the actual exact value
y_true = besselj(nu, x_query);

// 6. Display Results
disp("Interpolated value at x=" + string(x_query) + ": " + string(y_interp));
disp("True value at x=" + string(x_query) + ": " + string(y_true));
disp("Error: " + string(abs(y_true - y_interp)));

// 7. Visualization
clf();
x_smooth = linspace(0, 10, 100); // For plotting the smooth curve
y_smooth = interp(x_smooth, x_data, y_data, d);

plot(x_smooth, y_smooth, 'b-'); // Interpolated curve
plot(x_data, y_data, 'r*');     // Original known points
plot(x_query, y_interp, 'go');  // The point we found
xtitle("Bessel Function Interpolation (J0)", "x", "J0(x)");
legend(["Spline Curve", "Known Data Points", "Interpolated Point"]);
