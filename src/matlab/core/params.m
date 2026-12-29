% params.m - all project values

% Battery
R0 = 0.030;  R1 = 0.015;  C1 = 2000;
R2 = 0.010;  C2 = 20000;  OCV = 25;  Ipulse = 10;
Q = 5;  SoC0 = 0.8;
SoC_pts = [0 0.1 0.2 0.3 0.5 0.7 0.9 1.0];
OCV_pts = [20.3 22.4 23.1 23.6 24.5 25.6 27.7 29.4];
R0_pts  = [0.060 0.045 0.038 0.033 0.030 0.028 0.027 0.026];
Temp = 25;  kT = 0.02;
TempFac = 1 + kT*(25 - Temp);

% Converter
L = 100e-6;  Cb = 470e-6;
Vbat = 24;  Vref = 48;  D = 0.5;
Rl = 9.216;  Rl1 = 9.216;  Rl2 = 6.144;

% Control loops
Kpi = 0.02;  Kii = 50;
Kpv = 1;     Kiv = 200;
ILmax = 30;  ILmin = -20;

% Excitation and ripple detector
Aex = 0.2;  fex = 100;  fc = 10;
