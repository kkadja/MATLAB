clc
clear
x=linspace(0,1,1000000);
tic % start stopwatch
y1 = x.^2;% Calculation of y=x^2 using array math
arrayTime=toc % obtain elapsed time and assign it to variable
tic % restart stopwatch
n=1;
while n<=length(x)
    y2(n) = x(n)^2; % The same calculation using a loop
    n=n+1;
end
loopTime=toc % obtain elapsed time and assign it to variable
