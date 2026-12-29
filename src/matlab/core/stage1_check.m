params
dt = 0.1; t = 0:dt:300;
I = double(t >= 10 & t < 70) * Ipulse;   % 10 A pulse from 10 s to 70 s
v1 = zeros(size(t)); v2 = zeros(size(t));
for k = 1:length(t)-1
    v1(k+1) = v1(k) + dt*(-v1(k)/(R1*C1) + I(k)/C1);
    v2(k+1) = v2(k) + dt*(-v2(k)/(R2*C2) + I(k)/C2);
end
Vt = OCV - R0*I - v1 - v2;
plot(t, Vt); grid on; xlabel('t (s)'); ylabel('Vterminal (V)');
