params
dt = 0.1; t = 0:dt:600; N = length(t);
R0t = 0.030; R1t = 0.015; C1t = 2000;
a_t = exp(-dt/(R1t*C1t)); b_t = R1t*(1-a_t);

Icase = {5*ones(1,N), 5 + 1*sin(2*pi*0.05*t) + 0.5*sin(2*pi*0.5*t)};
names = {'Flat','Excited'};
R0e = zeros(2,N); R1e = zeros(2,N); ae = zeros(2,N);

for c = 1:2
    I = Icase{c};
    v1 = zeros(1,N);
    for k = 1:N-1
        v1(k+1) = a_t*v1(k) + b_t*I(k);
    end
    y = -R0t*I - v1;                 % y = Vt - OCV

    theta = zeros(3,1); P = 1e6*eye(3); lam = 1;
    for k = 2:N
        phi = [y(k-1); I(k); I(k-1)];
        K = P*phi/(lam + phi'*P*phi);
        theta = theta + K*(y(k) - phi'*theta);
        P = (P - K*phi'*P)/lam;
        a = theta(1);
        R0e(c,k) = -theta(2);
        b = -a*theta(2) - theta(3);
        R1e(c,k) = b/(1-a);
        ae(c,k)  = a;
    end
    fprintf('%s: R0 = %.4f  R1 = %.4f  a = %.5f\n', names{c}, R0e(c,N), R1e(c,N), ae(c,N));
end
fprintf('True:    R0 = %.4f  R1 = %.4f  a = %.5f\n', R0t, R1t, a_t);

figure;
subplot(2,1,1); plot(t,R0e(1,:),'r',t,R0e(2,:),'b',[0 600],[R0t R0t],'k--');
grid on; ylabel('R0 (ohm)'); legend('Flat','Excited','True'); ylim([-0.05 0.1]);
subplot(2,1,2); plot(t,R1e(1,:),'r',t,R1e(2,:),'b',[0 600],[R1t R1t],'k--');
grid on; ylabel('R1 (ohm)'); xlabel('t (s)'); ylim([-0.05 0.1]);
