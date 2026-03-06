% positive load, case c

% input parameters
D_cyl = 0.150;   % m
D_rod = 0.100;   % m
eff_h = 0.9;
eff_vol = 1;
v = 0.5;        % m/s piston speed, minus down, positive up
p2 = 5e5       % Pa

F_c = +40000     % N, minus verso il basso, plus up


A1 = (pi/4)*(D_cyl^2);
A_a = (pi/4)*((D_cyl^2)-(D_rod^2));
phi = A_a/A1
Q1 = v*A1;
Q2 = v*A1*phi

% pressure no friction
p1 = (p2*phi) - (F_c/(A1*eff_h))

% friction force
if v < 0
     F_mc = -p1*A1 + p2*A1*phi - F_c
else 
    F_mc = p1*A1 - p2*A1*phi + F_c
end


