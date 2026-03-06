% EXERCISE 2_5
D = 315e-6;     % m^3/rev
% gravitational load
M_m = 890;   % N*m
eta_v = 0.96;  
eta_h = 0.90; 
Q_m_liter = 180;       % l/min
Q_m = 180 * 1.666667e-5;   % m^3/s

% pressure difference accross the motor during hoisting
M_tm = M_m/eta_h
delta_p_hoist = (2*pi*M_tm)/D

% motor speed during hoisting
Q_tm = eta_v*Q_m;    
n_s = Q_tm/D;    % rev/s
n = n_s*60       % rev/min

% pressure difference across the motor during lowering
% negative loading
% putting at the numerator the efficiency

M_tm = M_m*eta_h;
delta_p_low = (2*pi*M_tm)/D

% motor speed at lowering
Q_tm = Q_m/eta_v;    
n_s = Q_tm/D;    % rev/s
n = n_s*60       % rev/min

% maximum power usage during use
P = Q_m*delta_p_hoist       % W
