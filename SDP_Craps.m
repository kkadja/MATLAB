%% Game of Craps - Group H

% This game of craps has been simplified from 12 different rules to 1 
% to make it easier to code - The Pass Line

clc
clear


sSize = 16;
zFactor = 5;
BGC = [0 255 255];
BGC2 = [255 215 0];

simpleDiceScene = simpleGameEngine('retro_simple_dice.png', sSize, sSize, zFactor, BGC);
retroPackScene = simpleGameEngine('retro_pack.png', sSize, sSize, zFactor, BGC2);

y = 2; 

while y == 2

fprintf("Welcome! You are now playing a game of Craps called 'Pass Line'\n")

bettingAmount = input("How much would you like to bet?\n");

if bettingAmount < 5
    fprintf("Sorry! You need to bet at least $5.\n");
    bettingAmount = 5;

end

diceRollOne = randi(6);
diceRollTwo = randi(6);
totalDiceRoll = diceRollOne + diceRollTwo;

fprintf("You rolled a %d and a %d\n", diceRollOne, diceRollTwo)

drawScene(simpleDiceScene, [diceRollOne, diceRollTwo])


if (totalDiceRoll == 7) || (totalDiceRoll == 11)
    fprintf('Yay! You won the game on your first throw\n')
    bettingAmount = bettingAmount * 2;
    fprintf("You won %d dollars.", bettingAmount)
    drawScene(retroPackScene, 916)

elseif (totalDiceRoll == 2) || (totalDiceRoll == 3) || (totalDiceRoll == 12)
        fprintf('Boo! You lost the game on your first throw\n')
        bettingAmount = 0; 
        fprintf("You won %d dollars.", bettingAmount)

        rollOrQuit = input("Do you want to roll (y) again or quit (x)? y/x", 's');

        drawScene(retroPackScene, [1023 1022])

        if isequal(rollOrQuit, "y")
            diceRollOne = randi(6);
            diceRollTwo = randi(6);
            totalDiceRoll = diceRollOne + diceRollTwo;
        elseif isequal(rollOrQuit, "x")
            y = 0;
        end
else 
    winningNumber = totalDiceRoll;

    fprintf('The number needed to win is %d!\n', winningNumber)

    i = 1;

    %(totalDiceRoll ~= winningNumber) || (totalDiceRoll ~= 7)
    while totalDiceRoll ~= winningNumber || 7
    
        rollAgain = input("Do you want to roll again (y) or quit (x)? y/x", 's');
    
        if isequal(rollAgain, "y")
            diceRollOne = randi(6);
            diceRollTwo = randi(6);
            totalDiceRoll = diceRollOne + diceRollTwo;
    
            fprintf("You rolled a %d and a %d. \n", diceRollOne, diceRollTwo)
    
            drawScene(simpleDiceScene, [diceRollOne, diceRollTwo])

        else 
            y = 0;
    
        end
        i = i + 1;
    end
end


if totalDiceRoll == winningNumber
    fprintf("Yay, you won rolling a %d. It only took you %d tries.\n", totalDiceRoll, i)
else 
    fprintf('Boo, you lost rolling a %d. And it took you %d tries.\n', totalDiceRoll, i)
end


end


