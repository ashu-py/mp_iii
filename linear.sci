function xdot=linear(t, x, A, u, B, omega)
    xdot=A*x+B*u(t,omega)
endfunction
function ut=u(t, omega)
    ut=sin(omega*t)
endfunction
A=[1 3;5 2];
//A=1;

B=[1;2;3];
omega=5;
y0=[1;0];
t0=0;
t=[0.1,0.2,0.5,1];
sol=ode(y0,t0,t,list(linear,A,u,B,omega))
plot(sol,t);
