% Class 15 Application

clc
clear

%% Warm-up Problem
% Use an fprintf statement to display the warning message if:

% 1. The temperature is above 78F OR below 65F, OR
% 2. The door is open AND the door open timer reads 5 minutes or greater, OR
% 3. The 0.5 micron particle detector reads greater than 1000 particles per cubic foot of air

temp = input('\nEnter a value for temperature: ');
door = input('\nIs the door open or closed?: ', 's');
doorTimer = input('\nWhat value is the door timer?: ');
particleDetector = input('\nWhat value is the particle detector?: ');

if temp > 78 || temp < 65 || (door == "open" && doorTimer >= 5) || (particleDetector > 1000)
    fprintf('\nWarning! Too hot')
else
    fprintf("\nNot Hot!")
end


% Application Problem

hours = load("hours.txt");
sumHours = sum(hours);

basePay = input('\nWhat is the base pay?: ');
amountPaid = basePay * sumHours;


% Total weekly pay

if sumHours <= 40
    fprintf('\nYour pay is: $%d', basePay * 40)
elseif sumHours > 40 && sumHours <= 50
    fprintf('\nYour base pay is: $%f', (basePay * 1.5) * 40)
elseif sumHours > 50 
    fprintf('\nYour pay is: $%d', ((basePay * 2) * 2) + (basePay * 40) + (basePay * 10))
end
