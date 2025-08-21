function [load_plane] = loadplane1(cargo_weights, plane_capacity)
% Solved using a while loop:

weights_loaded = [];

i = 1;

while i <= length(cargo_weights)
    if cargo_weights(i) <= plane_capacity
        weights_loaded = [weights_loaded cargo_weights(i)];
        plane_capacity = plane_capacity - cargo_weights(i);
    end

    i = i + 1;
end


% Print results to the command window as specified in the instructions
fprintf("\nThe following weights are loaded onto the plane: ");
weights_loaded

totalLoadedWeights = sum(weights_loaded);
fprintf("\nThe total weight loaded is %d pounds, and the unused capacity is %d pounds ", totalLoadedWeights, plane_capacity);



end





