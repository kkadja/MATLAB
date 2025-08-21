clc, clear

sSize = 16;
zFactor = 5;
BGC = [255 255 255];


dice = simpleGameEngine('retro_pack.png', sSize, sSize, zFactor, BGC);
money = simpleGameEngine('retro_pack.png', sSize, sSize, zFactor, BGC);
gameOn = simpleGameEngine('retro_pack.png', sSize, sSize, zFactor, BGC);
gameOff = simpleGameEngine('retro_pack.png', sSize, sSize, zFactor, BGC);

answer = input("Do you want to view the sprites? yes/no", 's');

while isequal(answer, "yes")
    prompt2 = input("\nWhich sprite do you wan to view? 1, 2, 3, or 4?");
    if isequal(prompt2, 1)
        % Example Image 1 - Dice 
        drawScene(dice, 895);
        xlabel('DICE Sprite')
        fprintf('\nCraps dice')
    elseif isequal(prompt2, 2)
        % Example Image 2 - Money
        drawScene(money, 916);
        xlabel('MONEY Sprite')
        fprintf('\nMoney shown in game')
    elseif isequal(prompt2, 3)
        % Example Image 3 - ON
        drawScene(gameOn, 824);
        xlabel('Game ON Sprite')
        fprintf('\nO sprite represents ON, which indicates start of the game')
    elseif isequal(prompt2, 4)
        % Example Image 4 - OFF
        drawScene(gameOff, 825);
        xlabel('Game OFF Sprite')
        fprintf('\nX sprite represents OFF, which indicates end of the game')
    end
end



%[r, c] = getMouseInput(my_scene);



%% Execution of Task
% Was any part of it very difficult? 
    % Getting it to display the sprites upon input.
% What questions will you have when you discuss this with your teammates or ask an instructional team member for help? 
    % How do you make it display sprites upon input by keyboard?
% Are there aspects of your plan you intend to change?
    % I intend to make it better at changing by request of keyboard.



