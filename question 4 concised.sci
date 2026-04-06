clc; clear; clf;

// 1. Define Legendre Function (Compact Recursive)
function y = Pn(n, x)
    if n==0 then y=ones(x); elseif n==1 then y=x;
    else y = ((2*n-1).*x.*Pn(n-1,x) - (n-1).*Pn(n-2,x))/n; end
endfunction

// 2. Verify Orthogonality: Integral Pn*Pm
n = 2; m = 2; // Change m to 1 to see result become 0
function z = integ_func(x), z = Pn(n,x).*Pn(m,x), endfunction
result = intg(-1, 1, integ_func);
disp("Orthogonality Result (Integral): " + string(result));
disp("Theoretical (2/(2n+1)): " + string(2/(2*n+1)));

// 3. Verify Recursion: (n+1)Pn+1 = (2n+1)xPn - nPn-1
x0 = 0.5; // Test point
LHS = (n+1)*Pn(n+1,x0);
RHS = (2*n+1)*x0*Pn(n,x0) - n*Pn(n-1,x0);
disp("Recursion Check (LHS - RHS = 0?): " + string(LHS - RHS));

// 4. Plot Legendre & Bessel
x = linspace(-1, 1, 100); t = linspace(0, 15, 100);
subplot(2,1,1); plot(x, Pn(0,x), 'r', x, Pn(1,x), 'g', x, Pn(2,x), 'b');
title("Legendre Polynomials"); legend(['P0','P1','P2']);

subplot(2,1,2); plot(t, besselj(0,t), 'r', t, besselj(1,t), 'g');
title("Bessel Functions"); legend(['J0','J1']);
