%% Define Variables
J= 2e-3;
b = 4e-3;
Rm= 2.6;
ng= 0.9;
nm=0.69;
Km=0.00767;
Kt=0.00767;
Kg=70;
Jm=3.87e-7;
Jl=2.933e-4;

%% System
s = tf ('s');
num = nm*ng*Kt*Kg;
den = J*Rm*s^2+s*(b*Rm+ng*nm*Km*Kt*Kg^2);
G = num/den;
sys=feedback(G,1);
step(sys);

%% PD Controler
C=0.8795*s+51.395;
sysPD=feedback(C*G,1);
%figure 
%step(sysPD);
%grid on;
%stepinfo(sysPD)

%% Lead Controler
C1=(s+40)/(s+87.42);
x=-40+42*1i;
k=rlocfind(C1*G,x);

sysLead=feedback(k*C1*G,1);
figure
step(sysLead);
grid on;

stepinfo(sysLead)

%% LeadLag
C2=(s+0.0151)/(s+0.01);
sysLeadLag=(1/s)*feedback(C1*C2*G,1);

%figure
%step(sysLeadLag);
%grid on;

%% Real Servo Motor Result
plot(plot_time,q_positio_Measured__Theta__deg_);
xlim([0.5 1]);
ylim([25 36]);
grid on;
