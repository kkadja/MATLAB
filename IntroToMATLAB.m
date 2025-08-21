% Defining the variables G, m1, m2, r and h
G = 6.6743e-11; %Gravitational constant in Nm^2/Kg^2
m1 = 1.8982e27;% Jupiter's mass in Kg
m2 = 1593; % Juno's mass in Kg
r = 69911e3; % Mean Radius of Jupiter in m
h = 4200e3; % Perijove altitude in m

% Calculate the Gravitational Force (F) below

F = (G * m1 * m2) / (r + h)^2;