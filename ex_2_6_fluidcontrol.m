% EXERCISE 2_6
rho = 900;    % kg/m^3
ni = 35e-6;   % m^2/s

Q_tm_liter = 50;     % l/min
n = 1000;           % rpm (rev/min)
n_s = n/60;
Q_tm = Q_tm_liter*1.666667e-5;       % m^3/s
% displacement 
D = Q_tm/n_s

% the leakage flow
delta_p = 90e5;      % Pa
M = 55;        % Nm
n_new = 970;   % rpm
n_s_new = n_new/60;
Q_m_new = 50*1.666667e-5;
Q_tm_new = 
Q_leak = (Q_tm_new-Q_m_new)*delta_p

% volumetric efficiency
eta_v = Q_tp/Q_p