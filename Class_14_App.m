

A = input('Enter an array A')
lenA = length(A);

if lenA == 0
    fprintf('Array A is empty\n')
elseif lenA == 1
        fprintf('Array A has 1 element\n')
else
        fprintf('Array A has %i\n', lenA)
end


% Second Demo

time = input('Please enter current time (0-2359)')

if 600 <= time & time < 1200 
    fprintf('Good morning\n')
elseif 1200 <= time & time < 1800
    fprintf('Good day\n')
elseif 1800 <= time & time < 2200
    fprintf('Good evening\n')
else 
    fprintf('Go to bed\n')
end