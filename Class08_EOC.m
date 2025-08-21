% freeThrowsAttempted: number of free throws attempted in each of the 5 games
freeThrowsAttempted = [10 8 7 5 9];
% freeThrowsConverted: number of free throws converted in each of the 5 games
freeThrowsConverted = [7 6 5 3 7];
% Assign freeThrowPercentage with the players free throw percentage for each game

freeThrowPercentage = 100 * freeThrowsConverted ./ freeThrowsAttempted