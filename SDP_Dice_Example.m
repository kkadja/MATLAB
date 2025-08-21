clc
clear
close all


% Initialize scene
my_scene = simpleGameEngine('retro_simple_dice.png',16,16,8);

% Set up variables to name the various sprites
dice_sprites = 1:6;
ex_sprite = 7;
skull_sprite = 8;
blank_die_sprite = 9;


% Random roll of 2 dice (1 row by 2 columns) ? only allow values up to 6
roll = randi(6, 1, 2)  
% Since the sprite IDs of the different faces are numbered 1 through 6, we
% can just use the roll vector as our displayed gameboard
drawScene(my_scene,roll)






%drawScene(my_scene, 1);
%pause(t);
bettingAmount = 0; % Minimum = $5
chipsPlaced = 0;
payoutAmount= 0;
chipsWon = 0;
chipsLost = 0; 
commission = 0;
gameStatus = true;
gameOn = "ON";
gameoff = "OFF";

%playGame = input("\nWould you like to play a game of Craps? yes/no");

if isEqual(playGame, "yes")
    fprintf("\nThere are many bets you can place when playing Craps!");
    fprintf("\nYou can bet: ")
    fprintf("\n\n\n\nPass Line")
    fprintf("\n\n\n\nSEVEN")
    fprintf("\n\n\n\nThe Field")
    fprintf("\n\n\n\nHard Ways")
    whatGame = input("Which Craps game would you like to play?");
end




rollDice = false;
diceOne = randi(6);
diceTwo = randi(6);

totalDiceRoll = diceOne + diceTwo;


prompt = "Which craps bet would you like to place?";



%% 1st roll 7 or 11 = Win. 1st roll 2, 3, 12 = Loose. 1st roll 4, 5, 6, 8, 9, 10 = "ON" and number must repeat before a 7 or 11 to win. 
passLineBet = "PASS LINE";
winNumber = 0;

if totalDiceRoll == 7 || 11
    fprintf("\nYay. You won on your first roll.")
elseif totalDiceRoll == 2 || 3 || 12
    fprintf("\nBooo. You lost on your first roll.")
else winNumber = totalDiceRoll
    fprintf("\nThe number needed to win is %d", winNumber)
    if totalDiceRoll == winNum
        fprintf("\nYay, you won by rolling a %d", totalDiceRoll)
    else 
        fprintf("\nBoo, you lost the game of Pass Line")
    end
end



%% 1 roll only. Roll any 7 -> (*5 chips)
sevenBet = "SEVEN";

if totalDiceRoll == 7
    chipsWon = chipsOnTable * 5;
    fprintf("\nYay, you won the Craps game of SEVEN. Here's how many chips you won: %d", chipsWon)
elseif totalDiceRoll ~= 7
    chipsLost = chipsPlaced;
    fprintf("\nBoo, you lost the Craps game of SEVEN. Here's how many chips you lost: %d", chipsLost)
end



%% Roll 3, 4, 9, 10, 11 = WIN. Roll 2, 12 = WIN (x2).
theFieldBet = "The Field";
if totalDiceRoll == 3 || 4 || 9 || 10 || 11
    fprintf("\nYay. You win!")
elseif totalDiceRoll == 2 || 12
    fprintf("\nYay, you win double (x2)!")
else 
    fprintf("Boo. You loose!")
end



%% If dice rolls with duplicate numbers (2s(4), 3s(6), 4s(8), 5s(10))
hardWaysBet = "Hard Ways Bet";
if diceOne == diceTwo
    fprintf("\nYay, you win the Hard Ways bet.")
else
    fprintf("\nBoo, you loose the Hard Ways bet.")
end





% Black Dices -> 856 : 864

% White Dices -> 888 : 896

% Spade Cards -> 628 : 640

% Club Cards -> 596 : 608

% Diamond Cards -> 564 : 576

% Heart Cards -> 532 : 544