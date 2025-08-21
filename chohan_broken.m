% A game of chohan with 2 players
clc
clear

% set up some constants to refer to odd and even. The specific numbers used
% here are arbitrary, and we are really just making the code more readable.
odd = 1;
even = 2;

Name1 = input('Enter Player1''s name', 's');
Name2 = input('Enter Player2''s name','s');

% Player 1
% Print current player and give instructions
fprintf('%i, choose your bet.\n',Name1);

%  input 
input_bet1 = input('Enter 1 for odd or 2 for even: ','s');

% Record the bet in the player bet vector. 
if input_bet1 == odd &&  input_bet1 == even
    player1_bet = input_bet1;
else
% if the user put anything else default to even
    fprintf('Invalid bet, defaulting to even.\n')
    player1_bet = even;
end

% Player 2
fprintf('%s, choose your bet.\n',Name2)
    
%  input 
input_bet2 = input('Enter 1 for odd or 2 for even: ','%f');
    
% Record the bet in the player bet vector. 
if input_bet2 == odd && input_bet2 == even
    player2_bet = input_bet2;
else
% if the user put anything else default to even
    fprintf('Invalid bet, defaulting to even.\n')
    player2_bet = even;
end


% Roll the dice! 
% This generates a 1 by 6 matrix of random integers from 1 to 6
% See "help randi" for more details
roll_vector = randi(6,1,6);

% Display the rolled dice % Need to create an error here. 
fprintf('The dice rolled are: %f',roll_vector);



% Calculate if the roll was even or odd using the mod() function  to
% calculate the remainder when divided by 2
total_roll = sum(roll_vector);
fprintf('\nThe sum of the dice rolled is %f \n',total_roll);
if mod(total_roll,2) == 1
    result = odd;
else
    result = even;
end

% announce winners

if player1_bet = result
    fprintf('Player 1 Wins! :)\n');
else
    fprintf('Player 1 Loses! :(\n');
end


if player2_bet = result
    fprintf('Player 2 Wins! :)\n');
else
    fprintf('Player 2 Loses! :(\n');
end