%datele problemei
V = 120; %dL
Ag = 0.8;
tgmax = 40; %min
Xb = 0.0054; %min 
Gb = 80;
Dg1 = 10000;
Dg2 = 40000;
Dg3 = 70000;
Dg4 = 100000;
p1 = 0.029;
p2 = 0.018;
p3 = 10e-6;
n = 0.211;

%functia procesului
numGp=(-Gb*p3)/(V*p2*n*(p1+Xb));
denGp=conv(conv([1/(p1+Xb) 1], [1/p2 1]), [1/n 1]);
t1=[1/(p1+Xb) 1];
t2=[1/p2 1];
t3=[1/n 1];
Gproces = tf(numGp, denGp)

%% regulator metoda a.)
Kr  = -0.025;
%Kr = -9.21;
Tf1 = 0.9671;
Tf2 = 0.5044;

numR = Kr*conv(conv([29.07 1],[55.56 1]),[4.739 1]);
denR = conv([29.07 0],conv([Tf1 1],[Tf2 1]));

Gr = tf(numR,denR)


%% reg test metoda b.) (mai bun)
Kr = -0.019;
%Kr = -5.19;
Tf1 = 0.066;
Tf2 = 30.12;

numR = Kr*conv(conv([29.07 1],[55.56 1]),[4.739 1]);

denR = conv([29.07 0],conv([Tf1 1],[Tf2 1]));

Gr = tf(numR,denR)


%% CMVK
Kr = -8.07
Kr = -0.0007;
Tf = 0.1214;

%% ctrb, obsv


A = [-p1-Xb -Gb 0;
      0 -p2 p3;
      0 0 -n];

B = [0;
     0;
     1/V];

C = [1 0 0];

D = 0;

P = [B A*B A^2*B];
Q = [C; C*A; C*A^2];

ctrb = det(P) %controlabilitate
obsv = det(Q) %observabilitate

%% reg stare
p1 = 0.029;
p2 = 0.018;
p3 = 10 * 10^-6;
n = 0.211;

V = 120;
Gb = 80;
Xb = 0.0054;

syms K1 K2 K3

ec1 = p1 + p2 + Xb + n + K3/V == 3.0166;

ec2 = p1*n + p1*K3/V + p2*n + p2*K3/V + ...
      p1*p2 + Xb*n + Xb*K3/V + Xb*p2 + ...
      p3*K2/V == 2.0498;

ec3 = p1*p2*n + p1*p2*K3/V + Xb*n*p2 + ...
      Xb*n*K3/V + p1*p3*K2/V + ...
      Xb*p3*K2/V + Gb*p3*K1/V == 0.0332;

sol = solve([ec1, ec2, ec3], [K1, K2, K3]);

disp('Valorile calculate pentru regulatorul de stare:');

fprintf('K1 = %f\n', double(sol.K1));
fprintf('K2 = %f\n', double(sol.K2));
fprintf('K3 = %f\n', double(sol.K3));

K1 = double(sol.K1);
K2 = double(sol.K2);
K3 = double(sol.K3);

%% metoda b
p1 = 0.029; 
p2 = 0.018; 
p3 = 10 * 10^-6; 
n = 0.211;

V = 120; 
Gb = 80; 
Xb = 0.0054;

syms K1 K2 K3

ec1 = p1 + p2 + Xb + n + K3/V == 16.6332;

ec2 = p1*n + p1*K3/V + p2*n + p2*K3/V + ...
      p1*p2 + Xb*n + Xb*K3/V + Xb*p2 + ...
      p3*K2/V == 0.551;

ec3 = p1*p2*n + p1*p2*K3/V + Xb*n*p2 + ...
      Xb*n*K3/V - p3*Gb*K1/V + ...
      p1*p3*K2/V + Xb*p3*K2/V == 0.00457;

sol = solve([ec1, ec2, ec3], [K1, K2, K3]);


fprintf('K1 = %f\n', double(sol.K1));
fprintf('K2 = %f\n', double(sol.K2));
fprintf('K3 = %f\n', double(sol.K3));

K1 = double(sol.K1);
K2 = double(sol.K2);
K3 = double(sol.K3);

%% reg si estimator 
Kr1 = -6.282859;
Kr2 = 30378.24;
Kr3 = 7.704;

Ke1 = 0.7362;
Ke2 = 0.00042;
Ke3 = -1.6832;

%% 
syms Ke1 Ke2 Ke3


ec1 = 0.0344 + 0.018 + 0.211 + Ke1 == c2;

ec2 = 0.0344*0.018 + 0.0344*0.211 + 0.018*0.211 + ...
      0.211*Ke1 + 0.018*Ke1 - 80*Ke2 == c1;

ec3 = 0.0344*0.018*0.211 + 0.018*0.211*Ke1 - ...
      80*0.211*Ke2 - 80e-6*Ke3 == c0;

sol = solve([ec1 ec2 ec3],[Ke1 Ke2 Ke3]);

Ke1 = double(sol.Ke1);
Ke2 = double(sol.Ke2);
Ke3 = double(sol.Ke3);

L = [Ke1;
     Ke2;
     Ke3]

%% test

clc;
clear;
close all;

% Datele problemei
p1 = 0.029;
p2 = 0.018;
p3 = 10e-6;
n  = 0.211;

V  = 120;
Gb = 80;
Xb = 0.0054;

% Coeficientii polinomului caracteristic dorit
c2 = 0.1992;
c1 = 0.00578;
c0 = 0.0000457;

syms K1 K2 K3

% Sistemul de ecuatii
ec1 = p1 + p2 + Xb + n + K3/V == c2;

ec2 = p1*n + p1*K3/V + p2*n + p2*K3/V + ...
      p1*p2 + Xb*n + Xb*K3/V + Xb*p2 + ...
      p3*K2/V == c1;

ec3 = p1*p2*n + p1*p2*K3/V + Xb*n*p2 + ...
      Xb*p2*K3/V - p3*Gb*K1/V + ...
      p1*p3*K2/V + Xb*p3*K2/V == c0;

% Rezolvare
sol = solve([ec1 ec2 ec3],[K1 K2 K3]);

% Conversie la numeric
K1 = double(sol.K1);
K2 = double(sol.K2);
K3 = double(sol.K3);

% Afisare rezultate
disp('Valorile calculate pentru regulatorul de stare:')
fprintf('K1 = %.6f\n',K1);
fprintf('K2 = %.6f\n',K2);
fprintf('K3 = %.6f\n',K3);

K = [K1 K2 K3]

A = [-(p1+Xb) -Gb 0;
      0      -p2 p3;
      0       0 -n];

B = [0;
     0;
     1/V];

C = [1 0 0];

K = [-6.282859 -30378.24 -7.704];

Kr = -1/(C*((A-B*K)\B));

disp('Kr = ')
disp(double(Kr))

%% 
clc;
clear;

c2 = 0.9996;
c1 = 0.1457;
c0 = 0.00578;

p1 = 0.029;
p2 = 0.018;
p3 = 10e-6;
n  = 0.211;

Gb = 80;
Xb = 0.0054;

syms Ke1 Ke2 Ke3

ec1 = p1 + p2 + Xb + n + Ke1 == c2;

ec2 = p1*n + p2*n + p1*p2 + Xb*n + Xb*p2 + ...
      Ke1*n + p2*Ke1 - Gb*Ke2 == c1;

ec3 = p1*p2*n + Xb*p2*n + p2*Ke1*n - ...
      Gb*n*Ke2 - Gb*p3*Ke3 == c0;

sol = solve([ec1 ec2 ec3],[Ke1 Ke2 Ke3]);

Ke1 = double(sol.Ke1);
Ke2 = double(sol.Ke2);
Ke3 = double(sol.Ke3);

fprintf('Ke1 = %.6f\n',Ke1);
fprintf('Ke2 = %.6f\n',Ke2);
fprintf('Ke3 = %.6f\n',Ke3);

L = [Ke1;
     Ke2;
     Ke3]

%% test

clc;
clear;

c2 = 2.0004;
c1 = 0.5834;
c0 = 0.0463;

syms Ke1 Ke2 Ke3

ec1 = 0.029 + 0.018 + 0.0054 + 0.211 + Ke1 == c2;

ec2 = 0.029*0.211 + 0.018*0.211 + 0.029*0.018 + ...
      0.0054*0.211 + 0.0054*0.018 + ...
      0.211*Ke1 + 0.018*Ke1 - 80*Ke2 == c1;

ec3 = 0.029*0.018*0.211 + 0.0054*0.018*0.211 + ...
      0.018*0.211*Ke1 - 80*0.211*Ke2 - ...
      80e-6*Ke3 == c0;

sol = solve([ec1 ec2 ec3],[Ke1 Ke2 Ke3]);

Ke1 = double(sol.Ke1)
Ke2 = double(sol.Ke2)
Ke3 = double(sol.Ke3)

L = [Ke1;
     Ke2;
     Ke3]
