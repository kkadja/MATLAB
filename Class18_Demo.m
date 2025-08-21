clc
clear

%% Demo 1 - Summing Example

% add all elements of vector V
%{
V = [2 4 6 8]

sum = 0;
for i=1:length(V)
    sum = sum + V(i)
end

V
sum

%}

%% Demo 2 - Create a vector using a for loop

%{
for k = 1:5
    V(k) = 0.5*(k-1)
end


for k = 1:4
    V(k) = 2*k
end

%}

%% Demo 3 - User inputs vector and counts positive numbers in vector

A = input('Please enter a vector with positive and negative elements');

count = 0;
for k = 1:length(A)
    if A(k)>= 0
        count = count +1;
    end
end

