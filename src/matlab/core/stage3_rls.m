params
dt = 0.1; t = 0:dt:600;

I_flat = 5*ones(size(t));
I_exc  = 5 + 1*sin(2*pi*0.05*t) + 0.5*sin(2*pi*0.5*t);

Vt_flat = sim_battery(I_flat, dt, R0, R1, C1, R2, C2, OCV);
Vt_exc  = sim_battery(I_exc,  dt, R0, R1, C1, R2, C2, OCV);

figure;
subplot(2,2,1); plot(t, I_flat);  grid on; title('Flat current');    ylabel('I (A)');
subplot(2,2,2); plot(t, I_exc);   grid on; title('Excited current');
subplot(2,2,3); plot(t, Vt_flat); grid on; ylabel('Vt (V)'); xlabel('t (s)');
subplot(2,2,4); plot(t, Vt_exc);  grid on; xlabel('t (s)');
