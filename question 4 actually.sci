// ==========================================================
// SCILAB CODE FOR QUESTION 4: Special Functions & Frobenius
// ==========================================================

clc; clear; clf;

// --- 1. Define Legendre Polynomial Function (Recursive) ---
// This function calculates Pn(x) using the standard recurrence relation
function y = legendre_rec(n, x)
    if n == 0 then
        y = ones(x);
    elseif n == 1 then
        y = x;
    else
        // Recursion: (n)*Pn = (2n-1)*x*Pn-1 - (n-1)*Pn-2
        p_minus_2 = ones(x); // P0
        p_minus_1 = x;       // P1
        p_curr = zeros(x);

        for k = 2:n
            p_curr = ((2*k - 1) .* x .* p_minus_1 - (k - 1) .* p_minus_2) / k;
            p_minus_2 = p_minus_1;
            p_minus_1 = p_curr;
        end
        y = p_curr;
    end
endfunction

// --- 2. Verify Orthogonality Integral ---
disp("--- Checking Orthogonality ---");
disp("Calculating Integral of Pn(x) * Pm(x) from -1 to 1");

// Helper function for the integrand
function z = integrand(x, n, m)
    z = legendre_rec(n, x) .* legendre_rec(m, x);
endfunction

// Case 1: n does not equal m (Should be 0)
n1 = 1; m1 = 2;
I1 = intg(-1, 1, list(integrand, n1, m1));
printf("Integration for n=%d, m=%d (Expected 0): %.4f\n", n1, m1, I1);

// Case 2: n equals m (Should be 2/(2n+1))
n2 = 2; m2 = 2;
I2 = intg(-1, 1, list(integrand, n2, m2));
theoretical = 2 / (2*n2 + 1);
printf("Integration for n=%d, m=%d (Expected %.4f): %.4f\n", n2, m2, theoretical, I2);


// --- 3. Show Recursion Relation ---
disp("");
disp("--- Verifying Recursion Relation ---");
disp("Relation: (n+1)P_{n+1} = (2n+1)xP_n - nP_{n-1}");

n_check = 2;
x_check = 0.5; // Test point

// Calculate terms manually
P_n_plus_1 = legendre_rec(n_check + 1, x_check);
P_n        = legendre_rec(n_check, x_check);
P_n_minus_1= legendre_rec(n_check - 1, x_check);

LHS = (n_check + 1) * P_n_plus_1;
RHS = (2*n_check + 1) * x_check * P_n - n_check * P_n_minus_1;

printf("At x=%.1f, n=%d:\n", x_check, n_check);
printf("LHS value: %.4f\n", LHS);
printf("RHS value: %.4f\n", RHS);
printf("Difference: %.4e (Close to 0 verifies the relation)\n", abs(LHS - RHS));


// --- 4. Plotting Pn(x) and Bessel Functions ---

// Setup Figure
x = linspace(-1, 1, 200);

// Plot 1: Legendre Polynomials
subplot(2, 1, 1);
plot(x, legendre_rec(0, x), 'r-', 'LineWidth', 2);
plot(x, legendre_rec(1, x), 'g-', 'LineWidth', 2);
plot(x, legendre_rec(2, x), 'b-', 'LineWidth', 2);
plot(x, legendre_rec(3, x), 'k-', 'LineWidth', 2);
xgrid();
title("Legendre Polynomials P_n(x)", "fontsize", 3);
legend(["n=0", "n=1", "n=2", "n=3"], 2);
xlabel("x"); ylabel("P_n(x)");

// Plot 2: Bessel Functions (j_theta/J_n)
// Note: Assuming Bessel functions of the first kind J_n(x)
x_bess = linspace(0, 15, 300);
subplot(2, 1, 2);
plot(x_bess, besselj(0, x_bess), 'r-', 'LineWidth', 2);
plot(x_bess, besselj(1, x_bess), 'g-', 'LineWidth', 2);
plot(x_bess, besselj(2, x_bess), 'b-', 'LineWidth', 2);
xgrid();
title("Bessel Functions J_n(x)", "fontsize", 3);
legend(["J_0(x)", "J_1(x)", "J_2(x)"], 1);
xlabel("x"); ylabel("J_n(x)");
