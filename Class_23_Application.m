%% Class 23 Application - Kelvin Kadja

clc
clear

%% Warmup Problem 

R = load("resistanceData.txt");

% my function call
[Temp] = tempCalc(R);

time = 5:5:24*60;

plot(time,Temp)

HighT = max(Temp);
LowT = min(Temp);

fprintf("The high temperature during the 24 hour time period is: %f\n", HighT);
fprintf("The low temperature during the 24 hour time period is: %f\n", LowT);

% Mean of the temperature over a 24 hour period
meanTemp = sum(Temp) / length(Temp);
fprintf("The mean of the temperature over a 24 hour period is: %f\n", meanTemp)


% Standard Deviation of the temperature over a 24 hour period
stdTemp = std(Temp);
fprintf("The standard deviation of the temperature over a 24 hour period is: %f\n", stdTemp)


% Mean temperature during the daytime (7am-7pm)
meanDayTemp = sum(Temp(1:144)) / length(Temp(1:144));
fprintf("The mean temperature during the daytime (7am-7pm) is: %f\n", meanDayTemp)


% Don't forget to create a flowchart


%% Application Problem

% You will be converting solution in Class 21 App into a user defined function.

cargo_weights = load('cargo_data.txt');

plane_capacity = 5000; 

loadplane1(cargo_weights, plane_capacity);



%% Evaluate Step
% Are the answers reasonable?
% Yes, the answers are reasonable because it stays below the plane's
% capacity







