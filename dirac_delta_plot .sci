clf; // Clear any existing figures
clc; // Clear the console

// 1. Define the Gaussian part (the Delta approximation)
function y = gaussian(x, sigma)
    // The term 1/sqrt(2*pi*sigma^2) * exp(...)
    norm_factor = 1 / (sigma * sqrt(2 * %pi));
    exponent = -((x - 2).^2) ./ (2 * sigma^2); // Element-wise operations
    y = norm_factor * exp(exponent);
endfunction

// 2. Define the full integrand: Gaussian * (x + 3)
function y = integrand(x, sigma)
    y = gaussian(x, sigma) .* (x + 3); // Element-wise multiplication
endfunction

// 3. Define the parameters
sigmas = [1, 0.1, 0.05]; // Reduced the last one slightly for better visibility in plot
// Note: sigma=0.01 is so narrow it might not plot well without a huge number of points
// roughly corresponding to the syllabus values [cite: 65]

x = 1:0.001:3; // Focus the plot range around x=2 (where the peak is)

// 4. Loop to Calculate and Plot
colors = ['b', 'g', 'r']; // Blue, Green, Red lines
style = [1, 1, 1];

for i = 1:length(sigmas)
    s = sigmas(i);
    y = integrand(x, s);

    // Plot the curve
    plot(x, y, 'Color', colors(i), 'Thickness', 2);

    // Calculate the numerical integral to display in the console
    area = intg(0, 4, list(integrand, s));
    printf("Sigma = %.2f  ->  Area = %.5f\n", s, area);
end

// 5. Formatting the Plot
xgrid();
title("Visualizing the Dirac Delta Property: $\int \delta(x-2)(x+3) dx$", "fontsize", 3);
xlabel("$x$", "fontsize", 3);
ylabel("$Integrand Value$", "fontsize", 3);
legend(["$\sigma = 1$", "$\sigma = 0.1$", "$\sigma = 0.05$"]);

// 6. Mark the expected peak location
plot([2, 2], [0, max(integrand(x, 0.05))], 'k--'); // Dashed vertical line at x=2
