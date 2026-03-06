D = 250e-6;   %m^3/rev
n = 75;     %rpm
delta_p = 315e5;   %Pa

format short

% efficiency 
n_v = 0.92;
n_h = 0.88;

% a positive load is when motor load is in the opposite direction of n_L, 

% theoretical volumetric flow 
Q_tm=D*n/60     %m^3/s
Q_tm_liter=Q_tm/(1.666667e-5)     %l/min
% real volumetric flow 
Q_m=Q_tm/n_v
Q_m_liter=Q_m/(1.666667e-5)     %l/min

% theoretical torque required
Mtm= (delta_p*D)/(2*pi)
% real torque required
Mm=Mtm*n_h

%% power from pump to fluid
%P_p_f=delta_p*Q_p
%% shaft power (from motor to the pump)
%P_ps_p=Mp*2*pi*n/60
%
%%total efficency
%n_tot=P_p_f/P_ps_p


