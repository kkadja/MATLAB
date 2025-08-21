a = ardiuno('COM4', 'Mega2560');

button = 'D0';


%{ 
code that continually reads the signal from the buttonusingreadDigitalPin 
%}

int time = 0.1;

% arduino has been connected
% pins and components have been defined


boolean c = true;

while c == true

    readDigitalPin(a, 'D2');

    if button == 1
        break;
    end

    % reads X coordinate of Joystick
    readJoystickSignal = readVoltage(a, 'A0');

    fprintf(readSignal);
    
    pause(time);
end
