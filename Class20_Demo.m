clc, clear

A = [12 4 6; 7 8 9; 23 4 1]

% Note - For this problem you might need to use an if statement


%{
[r, c] = size(A)
for i=1:r
    for j=1:c
        for i==j
            A(i, j)=A(i, j)*2;
            fprintf('diagonal element doubled')
%        else
%            A(i, j)=A(i, j)
        end
    end
end

%}

load CO2.mat

year = CO2(:, 1)

ave = CO2(:, 2)

NoY = 0;
for i = 1:length(ave)
    if ave(i)>400
        NoY=NoY+1;
    end
end


NoY

%% Using a while loop

clc, clear

load CO2.mat

year = CO2(:, 1)

ave = CO2(:, 2)

while i < length(ave)
    if ave(i)>400
        NoY=NoY+1;
    end
end



%% What year did the C02 go above 400?

clc, clear

load CO2.mat

year = CO2(:, 1)

ave = CO2(:, 2)

i=1;
while i < length(ave)
    if ave(i)>400
        first=year(i);
        break
    end
    i = i+1;
end


first


%% TRY: Using the find function




