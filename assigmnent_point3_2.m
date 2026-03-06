x0 = 0;
S = 1;        % m  STROKE
ta = 0.5      % s
delta_t = 5   % s
tc = delta_t -2*ta;
t_piston = linspace(0,5,1000);

if tc < 0
    error('tc negative, ta is too big');
end

% the position that is percurred in total,it is the sum of the areas
% Stot = S1 + S2 + S3 --> 0.5*vc*ta + vc*tc + 0.5*vc*ta

vC = S/(tc+ta);     % m/s
a0 = vC/ta;

% inizialize
x = zeros(size(t_piston));
v = zeros(size(t_piston));
a = zeros(size(t_piston));

% 1) Acceleration phase
i1 = (t_piston < ta);
v(i1) = a0*t_piston(i1);
x(i1) = 0.5*a0*t_piston(i1).^2;
a(i1) = a0;

% values at t=ta
x_ta = 0.5*a0*ta^2;

% 2) Constant velocity phase
i2 = (t_piston >= ta) & (t_piston < ta+tc);
v(i2) = vC;
x(i2) = x_ta + vC*(t_piston(i2)-ta);
a(i2) = 0;

% value at end of phase 2
x_ta_tc = x_ta + vC*tc;

% 3) Deceleration phase
i3 = (t_piston >= ta+tc);
tp = t_piston(i3) - (ta+tc);         % tp from 0 to ta
v(i3) = vC - a0*tp;
x(i3) = x_ta_tc + vC*tp - 0.5*a0*tp.^2;
a(i3) = -a0;

% sanity checks
fprintf("x(T)=%.6f m (target %.6f)\n", x(end), S);
fprintf("v(T)=%.6f m/s (target 0)\n", v(end));

figure; plot(t_piston,x); grid on; xlabel('t [s]'); ylabel('x [m]'); title('Position');
figure; plot(t_piston,v); grid on; xlabel('t [s]'); ylabel('v [m/s]'); title('Velocity');
figure; plot(t_piston,a); grid on; xlabel('t [s]'); ylabel('a [m/s^2]'); title('Acceleration');
%% FORCE
F0 = 10000;    % N
l0 = 0.5;     % m
m = 300;      % kg
g = 9.81;      % m/(s^2)

F = -m*g * ones(size(t_piston));        % default: only gravity

idx = (x > l0) & (v > 0);        % compaction only when advancing past l0
F(idx) = F0 - m*g;

figure
plot(t_piston,F)
xlabel('time [s]')
ylabel('force [N]')
title('Load force during cycle');


%% rotating motor
T_m = 3;  
t_motor = linspace(0,T_m,300);     % s BUT ONLY ESTIMATED (WHAT VALUE SHOULD IT BE?)
ta_m = 0.3;      %s
tc_m = T_m - 2*ta_m;
if tc_m < 0
    error('tc_m negative, ta_m is too big');
end

m_r = 1000;     % kg
r = 1;          % m
phi = pi;     % half circle
T_res = 30;      % Nm -- > resisting torque

omegaC = phi/(tc_m + ta_m);      % rad/s
alpha0 = omegaC/ta_m;           % rad/s^2

% initialize
theta = zeros(size(t_motor));
omega = zeros(size(t_motor));
alpha = zeros(size(t_motor));

% 1) Angular acceleration phase
i1 = (t_motor < ta_m);
omega(i1) = alpha0*t_motor(i1);
theta(i1) = 0.5*alpha0*t_motor(i1).^2;
alpha(i1) = alpha0;

% values at t=ta
theta_ta = 0.5*alpha0*ta_m^2;

% 2) Constant velocity phase
i2 = (t_motor >= ta_m) & (t_motor < ta_m+tc_m);
omega(i2) = omegaC;
theta(i2) = theta_ta + omegaC*(t_motor(i2)-ta_m);
alpha(i2) = 0;

% value at end of phase 2
theta_ta_tc = theta_ta + omegaC*tc_m;

% 3) Deceleration phase
i3 = (t_motor >= ta_m+tc_m);
tm = t_motor(i3) - (ta_m+tc_m);         % tp from 0 to ta
omega(i3) = omegaC - alpha0*tm;
theta(i3) = theta_ta_tc + omegaC*tm - 0.5*alpha0*tm.^2;
alpha(i3) = -alpha0;

% plots
figure
plot(t_motor,theta,'LineWidth',2)
grid on
xlabel('time [s]')
ylabel('\theta [rad]')
title('Hydraulic motor angular position')

figure
plot(t_motor,omega,'LineWidth',2)
grid on
xlabel('time [s]')
ylabel('\omega [rad/s]')
title('Hydraulic motor angular velocity')

figure
plot(t_motor,alpha,'LineWidth',2)
grid on
xlabel('time [s]')
ylabel('\alpha [rad/s^2]')
title('Hydraulic motor angular acceleration')


%% Directional Control Valves


t_cycle = linspace(0,15,1000);   % tempo totale del ciclo

valve1 = zeros(size(t_cycle));
valve2 = zeros(size(t_cycle));

% Valve I (cilindro)
valve1(t_cycle < 5) = 1;            % position a, expanding
valve1(t_cycle >=5 & t_cycle <10) = -1;   % position b, coming back
valve1(t_cycle >=10) = 0;           % neutral position

% Valve II (motore)
valve2(t_cycle >=10 & t_cycle <13) = 1;   % rotation
valve2(t_cycle >=13) = 0;

figure

subplot(2,1,1)
plot(t_cycle,valve1,'LineWidth',2)
ylim([-1.5 1.5])
grid on
title('Valve I operating cycle')
ylabel('state')
yticks([-1 0 1])
yticklabels({'b','0','a'})

subplot(2,1,2)
plot(t_cycle,valve2,'LineWidth',2)
ylim([-1.5 1.5])
grid on
title('Valve II operating cycle')
ylabel('state')
xlabel('time [s]')
yticks([0 1])
yticklabels({'0','a'})
