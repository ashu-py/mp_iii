// Question 4 : Fourier series sum

clc;
clear;
close;

// Define x range
x = linspace(-%pi, %pi, 1000);

// Number of terms
N = 50;

// Initialize sum
S = zeros(x);

// Series summation
for n = 1:N
    S = S + (0.2^n) * sin(n * x);
end

// Plot the result
plot(x, S);
xlabel("x");
ylabel("S(x)");
title("Fourier Series Sum: Σ (0.2)^n sin(nx)");
