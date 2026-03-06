% I think the velocity of oiston should be contìnstant but I am not sure,
% for sure the average speed is 
x0 = 0;
S = 1;        % m  STROKE
ta = 0.5      % s
delta_t = 5   % s
tc = delta_t -2*ta;

if tc < 0
    error('tc negative, ta is too big');
end

% the position that is percurred in total,it is the sum of the areas
% Stot = S1 + S2 + S3 --> 0.5*vc*ta + vc*tc + 0.5*vc*ta

vC = S/(tc+ta);     % m/s
a0 = vC/ta;

% inizialize
x = zeros(size(t));
v = zeros(size(t));
a = zeros(size(t));

% 1) Acceleration phase
i1 = (t < ta);
v(i1) = a0*t(i1);
x(i1) = 0.5*a0*t(i1).^2;
a(i1) = a0;

% values at t=ta
x_ta = 0.5*a0*ta^2;

% 2) Constant velocity phase
i2 = (t >= ta) & (t < ta+tc);
v(i2) = vC;
x(i2) = x_ta + vC*(t(i2)-ta);
a(i2) = 0;

% value at end of phase 2
x_ta_tc = x_ta + vC*tc;

% 3) Deceleration phase
i3 = (t >= ta+tc);
tp = t(i3) - (ta+tc);         % tp from 0 to ta
v(i3) = vC - a0*tp;
x(i3) = x_ta_tc + vC*tp - 0.5*a0*tp.^2;
a(i3) = -a0;

% sanity checks
fprintf("x(T)=%.6f m (target %.6f)\n", x(end), S);
fprintf("v(T)=%.6f m/s (target 0)\n", v(end));

figure; plot(t,x); grid on; xlabel('t [s]'); ylabel('x [m]'); title('Position');
figure; plot(t,v); grid on; xlabel('t [s]'); ylabel('v [m/s]'); title('Velocity');
figure; plot(t,a); grid on; xlabel('t [s]'); ylabel('a [m/s^2]'); title('Acceleration');
%% FORCE
F0 = 10000;    % N
l0 = 0.5;     % m
m = 300;      % kg
g = 9.81;      % m/(s^2)

F = -m*g * ones(size(t));        % default: only gravity

idx = (x > l0) & (v > 0);        % compaction only when advancing past l0
F(idx) = F0 - m*g;

figure
plot(t,F)
xlabel('time [s]')
ylabel('force [N]')
title('Load force during cycle');