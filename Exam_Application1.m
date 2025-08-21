% Use this script file to complete the Application problem
% Make sure to publish this file as a PDF

clc, clear

%% Application Problem 1
% Fd = 1/2 * ( p * Cd * A * V^2)

p = 1.225;

V = 0:32;

Cd = .24;
A = 2.34;
carFD = 1/2 * (p * Cd * (A .* (V.^2)));

% Plot Aerodynamic drag force versus velocity
figure(1)
plot(carFD, V, '-r')
xlabel('Aerodynamic Drag Force')
ylabel('Velocity')
title("Aerodynamic Drag Force vs. Velocity")