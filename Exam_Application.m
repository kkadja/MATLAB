% Use this script file to complete the Application problem
% Make sure to publish this file as a PDF

%% Question 1
% KE = 1/2 * ( m * w^2 * sin (w * t) * sin (w * t) 

%{
clc, clear

m1 = 6;

m2 = 9;

w = pi/2;

time = 0:4*pi;

m1KE = 1/2 * ( m1 * sind(w^2) * sind(w * time) * sind(w * time) )

m2KE = 1/2 * ( m2 * sind(w^2) * sind(w * time) * sind(w * time) )

plot(time, m1KE)

plot(time, m2KE)

%}

%% Question 2
% 1) count the number of instances that excess power was produced over the billing period
% 2) the total excess power produced and the total credit that Scarlet Gray is eligible for.

% Display 


%% Question 3


%% Question 4
