% EXERCISE 2_4
D = 32e-6;     %m^3/rev
n = 1200;      %rpm (rev/min)
n_s = 1200/60; % rev/s
M_m = 80;      % N*m

Q_m_liter = 40         % l/min
Q_m = 40 * 1.666667e-5;    % m^3/s
delta_p = 175e5;        % Pa

% positive load

% volumetric efficiency eta_v
eta_v = (D*n_s)/Q_m
% hydro-mechanical efficiency eta_h
eta_h = (M_m*2*pi)/(D*delta_p)

% total efficiency of the motor eta_m
eta_tot = eta_v*eta_h