% Thermal Resistance Modeling Using MATLAB
% This script analyzes cropped thermal images of conductive and insulating
% material samples. It extracts row-wise grayscale intensity profiles and
% compares measured temperature differences with theoretical conduction calculations.

clear;
clc;
close all;

%% Import thermal images

conductorRGB = imread("edited_conductor_image_(cropped).png");
insulatorRGB = imread("edited_insulator_image_(cropped).png");

%% Convert images to grayscale

conductorGray = rgb2gray(conductorRGB);
insulatorGray = rgb2gray(insulatorRGB);

%% Compute average grayscale intensity by row

conductorProfile = mean(conductorGray, 2);
insulatorProfile = mean(insulatorGray, 2);

%% Create normalized position vectors

conductorPosition = linspace(0, 1, length(conductorProfile));
insulatorPosition = linspace(0, 1, length(insulatorProfile));

%% Plot thermal image intensity profiles

figure;

plot(conductorPosition, conductorProfile, "LineWidth", 1.5);
hold on;
plot(insulatorPosition, insulatorProfile, "LineWidth", 1.5);
hold off;

xlabel("Normalized Position Along Sample");
ylabel("Average Grayscale Intensity");
title("Thermal Image Intensity Profile");
legend("Conductor", "Insulator", "Location", "best");
grid on;

%% Material data

material = ["Nylon"; "Acrylic"; "Pine"; "Steel"; "Copper"; "Aluminum"];

materialType = ["Insulator"; "Insulator"; "Insulator"; ...
                "Conductor"; "Conductor"; "Conductor"];

thermalConductivity = [0.27; 0.18; 0.15; 45; 401; 160]; % W/(m*K)

measuredDeltaT = [13.701; 48.3927; 44.318; ...
                  7.395; 5.838; 11.318]; % degrees C

%% Geometry

blockLength = 0.0254;              % meters
crossSectionArea = blockLength^2;  % square meters

%% Thermal resistance and heat transfer calculations

thermalResistance = blockLength ./ (thermalConductivity .* crossSectionArea);

heatTransferRate = measuredDeltaT ./ thermalResistance;

%% Organize results into a table

results = table( ...
    material, ...
    materialType, ...
    thermalConductivity, ...
    measuredDeltaT, ...
    thermalResistance, ...
    heatTransferRate);

disp(results);

%% Separate conductor and insulator groups

insulatorMask = materialType == "Insulator";
conductorMask = materialType == "Conductor";

%% Total heat transfer rates

totalHeatTransferInsulator = sum(heatTransferRate(insulatorMask));
totalHeatTransferConductor = sum(heatTransferRate(conductorMask));

%% Total thermal resistances

totalResistanceInsulator = sum(thermalResistance(insulatorMask));
totalResistanceConductor = sum(thermalResistance(conductorMask));

%% Theoretical total temperature differences

theoreticalDeltaTInsulator = totalHeatTransferInsulator * totalResistanceInsulator;
theoreticalDeltaTConductor = totalHeatTransferConductor * totalResistanceConductor;

%% Image-based grayscale intensity differences

conductorIntensityDifference = max(conductorProfile) - min(conductorProfile);
insulatorIntensityDifference = max(insulatorProfile) - min(insulatorProfile);

%% Display summary results

fprintf("\nThermal Model Results\n");
fprintf("---------------------\n");

fprintf("Total heat transfer rate through insulators: %.4f W\n", totalHeatTransferInsulator);
fprintf("Total heat transfer rate through conductors: %.4f W\n", totalHeatTransferConductor);

fprintf("\nTheoretical total delta T for insulators: %.4f C\n", theoreticalDeltaTInsulator);
fprintf("Theoretical total delta T for conductors: %.4f C\n", theoreticalDeltaTConductor);

fprintf("\nImage intensity difference for insulator sample: %.4f\n", insulatorIntensityDifference);
fprintf("Image intensity difference for conductor sample: %.4f\n", conductorIntensityDifference);