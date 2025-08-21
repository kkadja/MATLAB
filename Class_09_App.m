% publish('Class_09_App','pdf')


% Warmup problem 
B = 2;
H = 4;

Area = (B * H) / 2;

fprintf("right-angled triangle has area = %f", Area)


% Problem 2 
% P(in) = 0.5 * p * A * V^3
% p = 1.225
% A = (m * m)
% P(out) = C(p) * P(in)
% C(p) = n(a) * n(m) * n(e)
% Haliade X: height = 248m, rotor diameter = 220m
% n(a) = 39.7, n(m) = 96, n(e) = 94

% #1
Po = 0:1:20;

% #2
% Theoretical maximum power output
m1 = 248;
m2 = 220;
V = 12;

Pin = 0.5 * (1.225) * (m1 * m2) * (V * V * V);
C = 0.593;
Pout = C * Pin;

% #3
% Percentage Difference = ( ( (Ptmout) - (Pobout) ) / (Pobout) ) * 100

Pdiff = ( ( (Pin) - (Pout) ) / (Pout) ) * 100;

g = "\n\nAt a wind velocity of 12 m/s the results for the Haliade-X turbine are as follows";

fprintf("%s",g)

fprintf("\n\nThe output power generated is %f", Pin)

fprintf("\n\nThe theoretical maximum output power that can be generated according to BetzPs law is %f", Pout)

fprintf("\n\nThe percentage difference between the output power generated and the theoretical maximum output power is %f", Pdiff)



