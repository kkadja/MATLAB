clear, clc

% Warm up problem

x = linspace(-5*pi, 5*pi, 1000);

% define y1 and y2

y1 = cos(x);
y2 = 2*sin(x-pi/2);

figure(1)
plot(x, y1, '-. r')
hold on
plot(x, y2, '--b')
title('y1 = cos(x) and y2 = 2sin(x-pi/2)')
xlabel('x')
ylabel('y1 and y2')
legend('y1', 'y2')



% APPLICATION PROBLEM

income = readmatrix("US_Income_Inequality_Data.xlsx");
wealth = readmatrix("US_Wealth_Inequality_Data.xlsx");


figure(2)

% Income share
subplot(2, 1, 1);
IcolYear = income(:, 1);
IcolA = income(:, 2);
IcolB = income(:, 3);
IcolC = income(:, 4);
plot(IcolYear, IcolA, 'b');
hold on
plot(IcolYear, IcolB, 'r');
hold on
plot(IcolYear, IcolC, 'g')
title('Income Share (1913-2021)');
xlabel('Year')
ylabel('1% 10% 50%')
legend('1%', '10%', '50%')


%hold on

% Wealth share
subplot(2, 1, 2);
WcolYear = wealth(:, 1);
WcolA = wealth(:, 2);
WcolB = wealth(:, 3);
WcolC = wealth(:, 4);
plot(WcolYear, WcolA, 'b');
hold on
plot(WcolYear, WcolB, 'r');
hold on
plot(WcolYear, WcolC, 'g')
title('Wealth Share (1913-2021)');
xlabel('Year')
ylabel('1% 10% 50%')
legend('1%', '10%', '50%')

% Income share during my lifetime

dob = income(end-21: end, 1);
dobYear1 = income(end-21: end, 2);
dobYear2 = income(end-21: end, 3);
dobYear3 = income(end-21: end, 4);

figure(3)

plot(dob, dobYear1, 'b')
hold on
plot(dob, dobYear2, 'r')
hold on
plot(dob, dobYear3, 'g')
title('Income Share During My Lifetime');
xlabel('Year')
ylabel('1% 10% 50%')
legend('1%', '10%', '50%')


% Finding the Max, Min, and Mean 


bottomFifty = income(end-60:end, 4);

maxFifty = max(bottomFifty);
minFifty = min(bottomFifty);
meanFifty = mean(bottomFifty);



fprintf('\nThe maximum of the bottom 50 percent share of income over the years 1913 to 2021 is %f', maxFifty)
fprintf('\nThe minimum of the bottom 50 percent share of income over the years 1913 to 2021 is %f', minFifty)
fprintf('\nThe mean of the bottom 50 percent share of income over the years 1913 to 2021 is %f', meanFifty)












%vehicles = SpeedData(end-12:15, 3)
%speedMin = SpeedData(end-12:15, 1)
%speedMax = SpeedData(end-12:15, 2)




% Calculate Relative Frequency: #/total*100
RF = [];



% Calculate Cumulative Frequency (sum of all relative Frequencies and lower
CF = [];



% Calculate Average Speed for each of the speed ranges
AS = [];



% Plot RF vs. Speed Range Average and CF vs. Speed Range(Max)-same figure
figure(1)



% Statistical Analysis ------------

% Mode: Visual Estimation
ModeSpeed = 0;



% Graphical Analysis: Visual Estimation (doc yticks)
figure(2)

S15 = 0;
S50 = 0;
S85 = 0;



% Estimated Standard Deviation / Median Speed
ESD = 0;
MedianSpeed = 0;



% Calculated Standard Deviation / Mean Speed
MeanCalc = 0;
STDCalc = 0;


% Pace

% Percentage of cars in Pace


x = linspace();
ScaleFactor = 0;

Distance_From_Mean = [];


% yRF = [scale]/(std * sqrt(2pi)) * e ^ (-0.5 * (x-mean)^2 / (std)^2)
yRF = [];


k = 0.35;


% yCF = max / (1 + e^(-k * (x-mean)) )
yCF = [];


yRF_Pace = [];

Pace = zeros(1,3);

CarsInPace = zeros(1,3);

figure(3)





