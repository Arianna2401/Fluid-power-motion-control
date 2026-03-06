D = 63e-6;   %m^3/rev
n = 1500;     %rpm
delta_p = 100e5;   %Pa
Q_p = 88 * 1.6666667e-5;    %m^3/s
P_ps_p = 17500;     % W
mu = 0.029     % Pa*s

format short

% volumetric efficiency
Q_tp= D*n/60
n_v = Q_p/Q_tp

%hydro-mechanical efficiency
M_tp= (delta_p*D)/(2*pi)
M_tp_2= (Q_tp*delta_p)/((2*pi*n)/60)
n_h = (M_tp*2*pi*n/60)/P_ps_p

% total efficiancy of th pump
n_tot_p= n_v*n_h

% leakage constant for the pump, Klp
Klp = (1-n_v)*((mu*Q_tp)/delta_p)


%% theoretical volumetric flow 
%Q_tp=D*n/60;     %m^3/s
%Q_tp_liter=Q_tp/(1.67e-5)       %l/min
%% real volumetric flow 
%Q_p=n_v*Q_tp;                  %l/min      
%Q_p_liter=Q_p/(1.67e-5)
%
%
%% theoretical torque required
%Mtp= (delta_p*D)/2*pi
%% real torque required
%Mp=Mtp/n_h
%
%% power from pump to fluid
%P_p_f=delta_p*Q_p
%% shaft power (from motor to the pump)
%P_ps_p=Mp*2*pi*n/60
%
%%total efficency
%n_tot=P_p_f/P_ps_p
%
%
%