function [temperature] = tempCalc(resistance)
%UNTITLED2 Summary of function goes here
%   Detailed explanation goes here

B = 3560;
rinfinite = 6.522e-4;

temperature = B./log(resistance./rinfinite)-273.15;

%outputArg1 = inputArg1;

end