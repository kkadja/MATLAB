% Mini Project

clc
clear
close all

% Load the data
popVariation = readmatrix('IUCN_PopulationVariation.xlsx');

% Clean/modify the data if needed
year = popVariation(:, 1);
mammals = popVariation(:, 2);
birds = popVariation(:, 3);
reptiles = popVariation(:, 4);
amphibians = popVariation(:, 5);
fishes = popVariation(:, 6);
insects = popVariation(:, 7);
mulluscs = popVariation(:, 8);
otherInv = popVariation(:, 9);
plants = popVariation(:, 10);
fungi = popVariation(:, 11);

figure(1)
subplot(1, 1, 1)
plot(year, mammals, 'r')
hold on
plot(year, birds, 'g')
hold on
plot(year, reptiles, 'b')
hold on
plot(year, amphibians, 'c')
hold on
plot(year, fishes, 'm')
hold on
plot(year, insects, 'y')
hold on
plot(year, mulluscs, 'k')
hold on
plot(year, otherInv, '--r')
hold on
plot(year, plants, '--g')
hold on
plot(year, fungi, '--b')
hold on
title('IUCN Population Variance');
xlabel('Year')
ylabel('Animal')
legend('Mammals', 'Birds', 'Reptiles', 'Amphibians', 'Fishes', 'Insects', 'Mulluscs', 'Other Invertibrates', 'Plants', 'Fungi and Protist')

% Calculate relevant and representative statistics - central tendency,
% variation metrics, percent difference between any two years for different
% species


% Medians
medianMammalsCalc = median(mammals);
medianBirdsCalc = median(birds);
medianReptilesCalc = median(reptiles);
medianAmphibiansCalc = median(amphibians);
medianFishesCalc = median(fishes);
medianInsectsCalc = median(insects);
medianMulluscsCalc = median(mulluscs);
medianOtherInvCalc = median(otherInv);
medianPlantsCalc = median(plants);
medianFungiCalc = median(fungi);
medianAllValuesCalc = median(popVariation(:, 2:11));

fprintf('The median of all mammals is: %d', medianMammalsCalc)
fprintf('\nThe median of all birds is: %d', medianBirdsCalc)
fprintf('\nThe median of all reptiles is: %d', medianReptilesCalc)
fprintf('\nThe median of all amphibians is: %d', medianAmphibiansCalc)
fprintf('\nThe median of all fishes is: %d', medianFishesCalc)
fprintf('\nThe median of all insects is: %d', medianInsectsCalc)
fprintf('\nThe median of all mulluscs is: %d', medianMulluscsCalc)
fprintf('\nThe median of all other invertibrates is: %d', medianOtherInvCalc)
fprintf('\nThe median of all plants is: %d', medianPlantsCalc)
fprintf('\nThe median of all fungi is: %d', medianFungiCalc)


% Modes
modeMammalsCalc = mode(mammals);
modeBirdsCalc = mode(birds);
modeReptilesCalc = mode(reptiles);
modeAmphibiansCalc = mode(amphibians);
modeFishesCalc = mode(fishes);
modeInsectsCalc = mode(insects);
modeMulluscsCalc = mode(mulluscs);
modeOtherInvCalc = mode(otherInv);
modePlantsCalc = mode(plants);
modeFungiCalc = mode(fungi);
modeAllValuesCalc = mode(popVariation(:, 2:11));

fprintf('\nThe mode of all mammals is: %d', modeMammalsCalc)
fprintf('\nThe mode of all birds is: %d', modeBirdsCalc)
fprintf('\nThe mode of all reptiles is: %d', modeReptilesCalc)
fprintf('\nThe mode of all amphibians is: %d', modeAmphibiansCalc)
fprintf('\nThe mode of all fishes is: %d', modeFishesCalc)
fprintf('\nThe mode of all insects is: %d', modeInsectsCalc)
fprintf('\nThe mode of all mulluscs is: %d', modeMulluscsCalc)
fprintf('\nThe mode of all other invertibrates is: %d', modeOtherInvCalc)
fprintf('\nThe mode of all plants is: %d', modePlantsCalc)
fprintf('\nThe mode of all fungi is: %d', modeFungiCalc)


% Total of Each Animal
totalMammals = sum(popVariation(:, 2));
totalBirds = sum(popVariation(:, 3));
totalReptiles = sum(popVariation(:, 4));
totalAmphibians = sum(popVariation(:, 5));
totalFishes = sum(popVariation(:, 6));
totalInsects = sum(popVariation(:, 7));
totalMulluscs = sum(popVariation(:, 8));
totalOtherInv = sum(popVariation(:, 9));
totalPlants = sum(popVariation(:, 10));
totalFungi = sum(popVariation(:, 11));
totalAllValues = sum(popVariation(:, 2:11));


% Relative Frequency of Each Animal
RFMammals = mammals/totalMammals * 100;
RFBirds = birds/totalBirds * 100;
RFReptiles = reptiles/totalReptiles * 100;
RFAmphibians = amphibians/totalAmphibians * 100;
RFFishes = fishes/totalFishes * 100;
RFInsects = insects/totalInsects * 100;
RFMulluscs = mulluscs/totalMulluscs * 100;
RFOtherInv = otherInv/totalOtherInv * 100;
RFPlants = plants/totalPlants * 100;
RFFungi = fungi/totalFungi * 100;


% Cumulative Frequency of Each Animal
CFMammals = cumsum(RFMammals);
CFBirds = cumsum(RFBirds);
CFReptiles = cumsum(RFReptiles);
CFAmphibians = cumsum(RFAmphibians);
CFFishes = cumsum(RFFishes);
CFInsects = cumsum(RFInsects);
CFMulluscs = cumsum(RFMulluscs);
CFOtherInv = cumsum(RFOtherInv);
CFPlants = cumsum(RFPlants);
CFFungi = cumsum(RFFungi);


% ie, MeanCalc = (sum(SpeedData(:, 4) .* SpeedData(:, 3)))/totalCars;
meanCalcMammals = (sum(popVariation(:, 2) .* popVariation(:, 1))) / totalMammals;
meanCalcBirds = (sum(popVariation(:, 3) .* popVariation(:, 1))) / totalBirds;
meanCalcReptiles = (sum(popVariation(:, 3) .* popVariation(:, 1))) / totalReptiles;
meanCalcAmphibians = (sum(popVariation(:, 4) .* popVariation(:, 1))) / totalAmphibians;
meanCalcFishes = (sum(popVariation(:, 5) .* popVariation(:, 1))) / totalFishes;
meanCalcInsects = (sum(popVariation(:, 6) .* popVariation(:, 1))) / totalInsects;
meanCalcMulluscs = (sum(popVariation(:, 7) .* popVariation(:, 1))) / totalMulluscs;
meanCalcOtherInv = (sum(popVariation(:, 8) .* popVariation(:, 1))) / totalOtherInv;
meanCalcPlants = (sum(popVariation(:, 9) .* popVariation(:, 1))) / totalPlants;
meanCalcFungi = (sum(popVariation(:, 10) .* popVariation(:, 1))) / totalFungi;

fprintf('\nThe mean of the mammals is: %f', meanCalcMammals)
fprintf('\nThe mean of the birds is: %f', meanCalcBirds)
fprintf('\nThe mean of the reptiles is: %f', meanCalcReptiles)
fprintf('\nThe mean of the amphibians is: %f', meanCalcAmphibians)
fprintf('\nThe mean of the fishes is: %f', meanCalcFishes)
fprintf('\nThe mean of the insects is: %f', meanCalcInsects)
fprintf('\nThe mean of the mulluscs is: %f', meanCalcMulluscs)
fprintf('\nThe mean of the other invertibrates is: %f', meanCalcOtherInv)
fprintf('\nThe mean of the plants is: %f', meanCalcPlants)
fprintf('\nThe mean of the fungi is: %f', meanCalcFungi)


% ie, STDCalc = sqrt(sum(SpeedData(:, 4) .* (SpeedData(:, 3) - MeanCalc) .^2 )/(totalCars-1));
stdCalcMammals = sqrt( sum(mammals .* (year - meanCalcMammals) .^2 ) / (totalMammals-1));
stdCalcBirds = sqrt( sum(birds .* (year - meanCalcBirds) .^2 ) / (totalBirds-1));
stdCalcReptiles = sqrt( sum(reptiles .* (year - meanCalcReptiles) .^2 ) / (totalReptiles-1));
stdCalcAmphibians = sqrt( sum(amphibians .* (year - meanCalcAmphibians) .^2 ) / (totalAmphibians-1));
stdCalcFishes = sqrt( sum(fishes .* (year - meanCalcFishes) .^2 ) / (totalFishes-1));
stdCalcInsects = sqrt( sum(insects .* (year - meanCalcInsects) .^2 ) / (totalInsects-1));
stdCalcMulluscs = sqrt( sum(mulluscs .* (year - meanCalcMulluscs) .^2 ) / (totalMulluscs-1));
stdCalcOtherInv = sqrt( sum(otherInv .* (year - meanCalcOtherInv) .^2 ) / (totalOtherInv-1));
stdCalcPlants = sqrt( sum(plants .* (year - meanCalcPlants) .^2 ) / (totalPlants-1));
stdCalcFungi = sqrt( sum(fungi .* (year - meanCalcFungi) .^2 ) / (totalFungi-1));

fprintf('\nThe standard deviation of mammals is: %f', stdCalcMammals)
fprintf('\nThe standard deviation of birds is: %f', stdCalcBirds)
fprintf('\nThe standard deviation of reptiles is: %f', stdCalcReptiles)
fprintf('\nThe standard deviation of amphibians is: %f', stdCalcAmphibians)
fprintf('\nThe standard deviation of fishes is: %f', stdCalcFishes)
fprintf('\nThe standard deviation of insects is: %f', stdCalcInsects)
fprintf('\nThe standard deviation of mulluscs is: %f', stdCalcMulluscs)
fprintf('\nThe standard deviation of other invertibrates is: %f', stdCalcOtherInv)
fprintf('\nThe standard deviation of plants is: %f', stdCalcPlants)
fprintf('\nThe standard deviation of fungi is: %f', stdCalcFungi)



% Percent Difference Formula: (V1 - V2 / (V1 + V2 / 2) ) * 100

% Percent Difference between Mammals and Birds from 2010 to 2020
mammals2010 = popVariation(7, 2);
mammals2020 = popVariation(1, 2);

birds2010 = popVariation(7, 3);
birds2020 = popVariation(1, 3);

perDiffMammals = ( (mammals2010 - mammals2020) ) / ( (mammals2010 + mammals2020) / 2) * 100;

perDiffBirds = ( (birds2010 - birds2020) ) / ( (birds2010 + birds2020) / 2) * 100;

perDiff = perDiffMammals - perDiffBirds;


fprintf('\nThe percentage difference between mammals and birds from 2010 and 2020 is: %f', perDiff)











