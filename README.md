# Thermal Resistance Modeling Using MATLAB

This project uses MATLAB to process thermal images of conductive and insulating material samples and compare experimental temperature differences with theoretical heat conduction calculations.

The goal of this project was to connect experimental thermal image data with a basic  conduction model.

## Project Overview

The analysis focuses on two material groups:

**Insulators**
- Nylon
- Acrylic
- Pine

**Conductors**
- Steel
- Copper
- Aluminum

The MATLAB script converts cropped thermal images to grayscale, computes the average pixel intensity across each image row, and plots the resulting intensity profiles. These profiles are used to compare how the thermal image intensity changes across conductor and insulator samples.

The script also calculates thermal resistance and heat transfer rate using material properties, measured temperature differences, and sample geometry.

## Methods

The MATLAB analysis includes:

- Loading cropped thermal images
- Converting RGB images to grayscale
- Computing row-wise average grayscale intensity
- Plotting conductor and insulator image intensity profiles
- Calculating thermal resistance from material properties
- Estimating heat transfer rate from measured temperature differences
- Comparing conductor and insulator behavior using both image data and theoretical calculations

## Engineering Model

Thermal resistance was calculated using:

R = L / (k * A)

where:

- R is thermal resistance
- L is material length
- k is thermal conductivity
- A is cross-sectional area

Heat transfer rate was calculated using:

q = deltaT / R

where:

- q is heat transfer rate
- deltaT is the measured temperature difference across the material
- R is thermal resistance

## Skills Demonstrated

- MATLAB scripting
- Image processing
- Data visualization
- Experimental data analysis
- Thermal resistance modeling
- Heat conduction fundamentals
- Vectorized engineering calculations

## Repository Files

- thermal_analysis.m contains the MATLAB analysis script.
- edited_conductor_image_cropped.png contains the cropped conductor thermal image.
- edited_insulator_image_cropped.png contains the cropped insulator thermal image.

## Important Note

The thermal resistance calculations use measured temperature differences from the experiment, while the image-processing portion is used to visualize relative thermal intensity changes across the samples.
