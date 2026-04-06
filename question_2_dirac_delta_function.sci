// Scilab script for Dirac Delta Function Simulation (Fixed)
clear; clc; clf;

// Define the function using element-wise operators (.* and .^)
function y = integrand(x, sigma)
    a = 5;
    // Use .^ for squaring the vector elements
    gaussian = (1 / (sigma * sqrt(2 * %pi))) * exp(-(x - a).^2 / (2 * sigma^2));
    // Use .* for element-wise multiplication
    y = gaussian .* (x + 3);
endfunction

sigmas = [1, 0.1, 0.01];
printf("Results of the Integration:\n");
printf("----------------------------\n");

for i = 1:length(sigmas)
    s = sigmas(i);
    // intg handles the integration numerically
    res = intg(0, 10, list(integrand, s));
    printf("For sigma = %.2f, Integral = %.4f\n", s, res);

    // Plotting with element-wise operators
    x_vals = linspace(2, 8, 1000);
    // Note the .^ before the 2
    y_plot = (1 / (s * sqrt(2 * %pi))) * exp(-(x_vals - 5).^2 / (2 * s^2));
    plot(x_vals, y_plot);
end

legend(['sigma=1'; 'sigma=0.1'; 'sigma=0.01']);
xtitle("Gaussian Representation of Dirac Delta Function", "x", "Amplitude");
