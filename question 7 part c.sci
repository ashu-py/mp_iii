// 1. Define the function
function y = f(x)
    y = 1 ./ (x.^2 + 2);
endfunction

// 2. Set limits
// We use a large number to approximate infinity for the complex analysis check
lower_lim = -100;
upper_lim = 100;

// 3. Method A: Numerical Integration (Trapezoidal Rule manually implemented)
// This shows you how integration works 'under the hood'
N_points = 1000; // Number of strips
h = (upper_lim - lower_lim) / N_points; // Step size
x_trap = linspace(lower_lim, upper_lim, N_points+1);
y_trap = f(x_trap);

// Trapezoidal formula: h * ( (y0 + yn)/2 + sum(y1...yn-1) )
integral_manual = h * ( (y_trap(1) + y_trap($))/2 + sum(y_trap(2:$-1)) );

// 4. Method B: Scilab Built-in Integration (Adaptive Quadrature)
// intg(a, b, function, tolerance)
integral_computer = intg(lower_lim, upper_lim, f);

// 5. Method C: Theoretical Value (from Complex Analysis)
// Integral from -inf to +inf of 1/(x^2+a^2) is pi/a
integral_theory = %pi / sqrt(2);

// 6. Display Results
disp("Manual (Trapezoidal) Integration: " + string(integral_manual));
disp("Computer (intg) Integration:      " + string(integral_computer));
disp("Theoretical (Complex Analysis):   " + string(integral_theory));

// Note: The manual and computer values will differ slightly from theory
// because we integrated from -100 to 100, not -infinity to +infinity.
