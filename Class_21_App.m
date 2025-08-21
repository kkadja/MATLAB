clc
clear

%% Warmup Problem 
for N = 1:500 
    if sum (1:N) > 1000
        break
    end
end
 
fprintf('The sum of integers from 1 through %i exceeds 1000\n', N)

% Repeat the above using a while loop

i = 1;

while i <= 500
    if sum(i:500) > 1000
        break
    end
    i = i + 1;
end



%% Application Problem

% Solve the problem using a WHILE LOOP

clc, clear

% load data - in pounds
cargo_weights=load('cargo_data.txt');

% Set maximum capacity of the cargo plane
plane_capacity = 5000; 

weights_loaded = [];

k = 1;
while k <= length(cargo_weights)

    if cargo_weights(k) <= plane_capacity
        weights_loaded = [weights_loaded cargo_weights(k)];
        plane_capacity = plane_capacity - cargo_weights(k);
    end

    k = k + 1;
end


% Print results to the command window as specified in the instructions
fprintf("\nThe following weights are loaded onto the plane: ");
weights_loaded

totalWeightsLoaded = sum(weights_loaded);
fprintf("The total weight loaded is %d pounds, and the unused capacity is %d pounds ", totalWeightsLoaded, plane_capacity);

% EVALUATION
% Yes, the answers are reasonable because it stays below the plane's
% capacity

% Solve the problem using a FOR LOOP

% load data - in pounds
weights=load('cargo_data.txt');

% Set maximum capacity of the cargo plane
capacity = 5000;

loadedWeights = [];

for i=1:length(weights)

    if weights(i) <= capacity
        loadedWeights = [loadedWeights weights(i)];
        capacity = capacity - weights(i);
    end
end

% Print results to the command window as specified in the instructions
fprintf("\nThe following weights are loaded onto the plane: ");
loadedWeights

totalLoadedWeights = sum(loadedWeights);
fprintf("The total weight loaded is %d pounds, and the unused capacity is %d pounds ", totalLoadedWeights, capacity);

% EVALUATION
% Yes, the answers are reasonable because it stays below the plane's
% capacity




