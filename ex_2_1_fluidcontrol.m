D = (36e-6);   %m^3/rev
n = 3000;     %rpm
delta_p = 120e5;   %Pa

% efficiency 
n_v = 0.94;
n_h = 0.98;

% theoretical volumetric flow 
Q_tp = D*n/60;     %m^3/s
Q_tp_liter = Q_tp/(1.67e-5)       %l/min
% real volumetric flow 
Q_p = n_v*Q_tp;                       
Q_p_liter = Q_p/(1.67e-5)       %l/min 


% theoretical torque required
Mtp= (delta_p*D)/(2*pi)
% real torque required
Mp=Mtp/n_h

% power from pump to fluid
P_p_f = delta_p*Q_p
% shaft power (from motor to the pump)
P_ps_p = Mp*2*pi*n/60

%total efficency
n_tot = P_p_f/P_ps_p


