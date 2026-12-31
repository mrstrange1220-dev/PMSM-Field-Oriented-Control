% PMSM Motor Parameters from a Research Paper
Ts = 1/50000;
Fc = 5000;
Vdc = 560;   % 560
% Electrical Parameters
R = 0.05; % Stator phase resistance in Ohm
ld = 0.0007552; % d-axis inductance in Henry
lq = 0.0008348; % q-axis inductance in Henry
psi_f = 0.192;  

lemda = psi_f;% Flux linkage in Wb-turn
% Mechanical Parameters
J = 0.011; % Inertia in Kgm^2 0.011
B = 0.001417; % Viscous damping in Nms 0.001417
P = 4; % Pole numbers
Tf = 0; % Static friction in Nm
% Operating Parameters
Speed_rated = 3000; % Rated speed in rpm
max_voltage_V = 560;% Maximum rated voltage in Volts
p = P/2; % number pole pairs
T_rated = 87.75; %rated torque for the machine

%--------------------------------------------------------------------     
% for dtc control there is no concept of id so psi_f = psi_Stator_ref
psi_S_rated = psi_f;
Ls=  0.0007552;   
%took same for dtc control model too
%delta_T for hysteresis comparator is 2-10% of rated torque so
delta_t = 0.02*T_rated;     % 0.1*
%delta_T for hysteresis comparator is 1-5% of rated torque so
delta_psi = 0.02*psi_S_rated;    %0.6*    

% speed PI 
kp = 0.9;  
ki = 0.01; 
%-------------------------------------------------------------------

%speed controller
%Id PI
kp_id = 4.74;
ki_id = 314;
%speed PI
kp_wm = 4.5;  %8.5
ki_wm = 1e3;   %e3
%Iq PI
kp_iq = 5.32;
ki_iq = 314;

% ----------------------------- v/f ------------------------------
V_boost = R*1000;
Kp_w = 0.01;
Ki_w = 0.05;
K_aw = 20;
V_LLrated = 800;
