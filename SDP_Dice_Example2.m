clc
clear
close all


% Initialize scene
my_scene = simpleGameEngine('retro_dice.png',16,16,8);

% Set up variables to name the various sprites
empty_sprite = 1;
face_sprites = 11:16;
unselected_die_sprite = 2;
selected_die_sprite = 7;

% Random roll of 5 dice (1 row by 5 columns) - only allow values up to 6
roll = randi(6, 1, 5)

% create a vector of the corresponding die face sprites
roll_sprites = face_sprites(roll);

% initally all dice are unselected
die_sprites = unselected_die_sprite *  ones(1,5);

% Draw the scene
drawScene(my_scene,die_sprites,roll_sprites)

% The user has selected the 2nd and 5th die to keep, they are highlighted blue
die_sprites(2) = selected_die_sprite;
die_sprites(5) = selected_die_sprite;

% Draw the scene
drawScene(my_scene,die_sprites,roll_sprites)
