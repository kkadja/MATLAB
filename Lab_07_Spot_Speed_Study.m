% Lab 07 - Spot Speed Study Lab

clc
clear
close all


% Import Speed Data
SpeedData = readmatrix('Spot Speed Data.xlsx');

SpeedData = [SpeedData(:, 1) SpeedData(:, 2) SpeedData(:, 5)];

SpeedData = SpeedData(11:33, :);





totalCars = sum(SpeedData(:, 3));


RF = SpeedData(:, 3)/totalCars * 100;

SpeedData = [SpeedData(:,:) RF];

CF = cumsum(RF);



SpeedData = [SpeedData(:,:) CF];

AS = SpeedData(:, 1) + SpeedData(:, 2)/2;

SpeedData = [SpeedData(:, 1:2), AS, SpeedData(:, 3:end)];



figure(1)
subplot(2, 1, 1)
plot(AS, RF, '-ro');
subplot(2, 1, 2)
plot(SpeedData(:, 2), CF, '-bx')

ModeSpeed = 47;

figure(2)
subplot(2, 1, 1)
plot(AS, RF, '-ro');
subplot(2, 1, 2)
plot(SpeedData(:, 2), CF, '-bx')
yticks([0 15 50 85 100])
grid minor


S15 = 27.9;
S50 = 31.63;
S85 = 36.35;


ESD = (S85 - S15) / 2;

MedianSpeed = S50;

MeanCalc = (sum(SpeedData(:, 4) .* SpeedData(:, 3)))/totalCars;
STDCalc = sqrt(sum(SpeedData(:, 4) .* (SpeedData(:, 3) - MeanCalc) .^2 )/(totalCars-1));


x = linspace(22, 61);

ScaleFactor = (sum(RF)/12 * 100) / pi();


Distance_From_Mean = x - MeanCalc;

yRF = ScaleFactor/(STDCalc * sqrt(2 * pi())) * exp((-0.5 * Distance_From_Mean .^2 )/ STDCalc ^2);



k = 0.35;

yCF = 100 ./ (1 + exp(-k * Distance_From_Mean));


figure(2)
subplot(2, 1, 1)
plot(AS, RF, 'ro', x, yRF, '-r')
xlim([22 61])
subplot(2, 1, 2)
plot(SpeedData(:, 2), CF, 'bx', x, yCF, '-b')
yticks([0 15 50 85 100])
grid minor
xlim([22 61])


yRF_Pace = ScaleFactor/(STDCalc * sqrt(2 * pi())) * exp((-0.5 * (Distance_From_Mean + 10 ) .^2 )/ STDCalc ^2);



figure(2)
subplot(2, 1, 1)
plot(AS, RF, 'ro', x, yRF, '-r', x, yRF_Pace, '-g');
grid minor
xlim([22 61])
subplot(2, 1, 2)
plot(SpeedData(:, 2), CF, 'bx', x, yCF, '-b')
yticks([0 15 50 85 100])
grid minor
xlim([22 61])


Pace = [43.3, 53.3, 10.99];


CarsInPace = zeros(1,3);
CarsInPace(1) = 15;
CarsInPace(2) = 85;
CarsInPace(3) = CarsInPace(2) - CarsInPace(1);


figure(3)
subplot(2, 1, 1)
plot(AS, RF, 'ro', x, yRF, '-r');
xlim([22 61])
subplot(2, 1, 2)
plot(SpeedData(:, 2), CF, 'bx', x, yCF, '-b')
xlim([22 61])


subplot(2, 1, 1)
text(ModeSpeed, 27.27, "\leftarrow Mode - 47mph")

subplot(2, 1, 2)
line([19 MedianSpeed], [50 50]);
text(MedianSpeed, 50, "\leftarrow Median = P50 = 31.63");











