clear; clc;

// Define the integrand function
// We use a list structure so we can pass 'sigma' as a parameter dynamically
function y = f(x, sigma)
    gaussian = (1 / (sigma * sqrt(2 * %pi))) * exp(-((x - 2)^2) / (2 * sigma^2));
    y = gaussian * (x + 3);
endfunction

// List of sigma values to test as per the syllabus
sigmas = [1, 0.1, 0.01];

disp("Sigma      Integral Result");
disp("-------------------------");

// Loop through each sigma value
for i = 1:length(sigmas)
    s = sigmas(i);

    // We integrate from -10 to 10 (sufficient range since the peak is at x=2)
    // We pass the function 'f' and the parameter 's' using the list() method
    result = intg(-10, 10, list(f, s));

    // Display the result formatted to show convergence
    printf("%.2f       %.6f\n", s, result);
end

plot(result,s)
