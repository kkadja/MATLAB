% Use this script file to complete the Application problem
% Make sure to publish this file as a PDF


%% Application Problem 2

% Using a loop of your choice and an if statement, 
% determine the first year that the Deaths per 100k value fell below 12.

% Use fprintf to print the answer. Make sure not to hard code your answer.


fatalities = readmatrix('AutoFatality.xlsx');

i = 1;
year = [fatalities(:, 1)];
deaths = [fatalities(:, 2)]
firstYear = 0;

while i < length(deaths)
    if deaths(i) < 12 
        firstYear = [year(i) deaths(i)]
    end
    i = i + 1;
end

%{
firstYear = 0;
for i=1:length(fatalities(:, 2))
    if fatalities(i, 1) < 12
        firstYear = fatalities(i, 2)
    end
end
%}

firstYear;

fprintf("\nThe first year that the Deaths per 100k value fell below 12 is: %f", firstYear)