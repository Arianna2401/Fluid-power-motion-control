D = 50e-6;   %m^3/rev
n = 1500;     %rpm
delta_p = 200e5;   %Pa

format long

% efficiency 
n_v = 0.95;
n_h = 0.9;

% theoretical volumetric flow 
Q_tp=D*n/60     %m^3/s
% real volumetric flow 
Q_p=n_v*Q_tp

% theoretical torque required
Mtp= (delta_p*D)/2*pi
% real torque required
Mp=Mtp/n_h

% power from pump to fluid
P_p_f=delta_p*Q_p
% shaft power (from motor to the pump)
P_ps_p=Mp*2*pi*n/60

%total efficency
n_tot=P_p_f/P_ps_p


