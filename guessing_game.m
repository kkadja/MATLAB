% A game where players take turns trying to guess a secret number between
% 1 and 10, with the following assumptions:
%   The secret number is random
%   The number of players is variable
%   The player can see each other’s guesses


% initialize variables
game_over_flag = false;
secret = randi([1 10]);
max_players = input('Enter number of players: ');
player_turn_flag = 1;

% main game loop
while ~game_over_flag    
    % player turn
    fprintf('Player %i\n', player_turn_flag);
    guess = input('Pick a number: ');
    
    % check for game over
    if guess == secret
        game_over_flag = true;
        winner = player_turn_flag;
    end
    
    % go to the next player's turn
    player_turn_flag = player_turn_flag + 1;
    if player_turn_flag > max_players
        player_turn_flag = 1;
    end
end
fprintf('player %i wins!\n',winner)

