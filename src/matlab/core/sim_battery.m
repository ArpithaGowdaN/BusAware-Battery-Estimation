function Vt = sim_battery(I, dt, R0, R1, C1, R2, C2, OCV)
% 2RC battery, Euler method
n = length(I);
v1 = zeros(1,n); v2 = zeros(1,n);
for k = 1:n-1
    v1(k+1) = v1(k) + dt*(-v1(k)/(R1*C1) + I(k)/C1);
    v2(k+1) = v2(k) + dt*(-v2(k)/(R2*C2) + I(k)/C2);
end
Vt = OCV - R0*I - v1 - v2;
end
