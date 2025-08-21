clc 

clear


weight = [0 0.22 0.441 0.661 0.882];

deflection = [0 0.008 0.015 0.023 0.031];

plot(weight, deflection);

x = 1:5;

%y = [1 4 9 16 25]

y1 = x.^2;

y2 = load('y2.txt')

plot(x, y1, 'r*')

hold on

plot(x, y2, 'b:')

title('Experimental vs. Theoretical Data')

xlabel('Data points (units)')

ylabel('Y2 (units)')

legend('Experimental', 'Theoretical')



