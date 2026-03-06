S=2;
T=3;
V=1;
m=100; %kg
g = 9.81;

A = [T^3    T^4     T^5;
     3*T^2  4*T^3   5*T^4;
     6*T    12*T^2  20*T^3];

b = [S; V; 0];

k = A\b;

k3 = k(1);
k4 = k(2);
k5 = k(3);

t = linspace(0,T,500);
s = k3*t.^3 + k4*t.^4 + k5*t.^5;
plot(t,s); grid on

% plot velocitity
figure
v = gradient(s,t);
plot(t,v); grid on

% plot acceleration
figure
a = gradient(v,t);
plot(t,a); grid on

% force = m*a
F = m*a + m*g;
Fmax = max(F)

% plot force/time
figure
plot(t,F); grid on
xlabel('time');
ylabel('Force');


% jerk
j = gradient(a);
figure; plot(t,j); grid on
xlabel('time [s]'); ylabel('jerk [m/s^3]');