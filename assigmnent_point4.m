% POINT 4
p_max = 210e5;    % Pa
F_max = 7057;      % N
vC = 0.22222     % m/s from the first code, DO WE NEED TO CONSIDER THE TRANSITION PHASE OF STARTING AND STOPPING?)

% bore area
A_min = F_max/p_max     %m^2

D = sqrt(4*A_min/pi);   % m

fprintf('Minimum piston area = %.6e m^2\n',A_min)
fprintf('Minimum piston diameter = %.4f m\n',D)
fprintf('Minimum piston diameter = %.2f mm\n',D*1000)

% nearest size from the catalogue
D_cyl = 0.025;     % chosen from the catalogue
d_rod = 0.012;     % chosen from the catalogue
% actual section 
A_cyl = pi*D_cyl^2/4;

D_rod = 0.012;    % m 
A_rod = (pi*(d_rod^2))/4;
A_ann = A_cyl - A_rod; 
fi = A_ann/A_cyl;

fprintf('Chosen cylinder diameter = %.0f mm\n',D_cyl*1000)
fprintf('Rod area = %.6e m^2\n',A_rod)
fprintf('Annulus area = %.6e m^2\n',A_ann)

%% Force

% Out-stroke
%Qi_out = vC*A_cyl;
%Qo_out = fi*vC*A_cyl;
%
%Ft_c_out = p1_out*A_cyl - p2_out*fi*A_cyl;     % positive load
%
% In-stroke 
%Qi_in = fi*vC*A_cyl;
%Qo_in = A_cyl*vC;
%
%Ft_c_in = p1_in*A_cyl - p2_in*fi*A_cyl;     % negative load 
%
%
% Flow rate of the cylinder
%%??? eta_v = 
%Q_cyl = A_cyl*vC   %TRASCURO LE PERDITE?? /eta_v;   % m^3/s
%

%% Flow 
Q_cyl = A_cyl*vC;           % 
Q_Lmin = Q_cyl*60000;    % l/min

% hydraulic power
P_hyd = p_max * Q_cyl;

fprintf('Flow in the cylinder m^3/s = %.6e m^3/s\n',Q_cyl)
fprintf('Flow in the cylinder l/min = %.6e l/min\n',Q_Lmin)
fprintf('Hydraulic power = %.6e \n',P_hyd)