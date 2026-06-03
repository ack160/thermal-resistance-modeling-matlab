# thermal-resistance-modeling-matlab
MATLAB analysis of thermal image intensity profiles and thermal resistance calculations
# Thermal Resistance Modeling Using MATLAB

This project uses MATLAB to process FLIR thermal images of conductive and insulating material samples and compare experimental temperature differences with theoretical heat conduction calculations.

The goal was to connect experimental thermal image data with a basic engineering model for one-dimensional conduction.

## Project Overview

The MATLAB script analyzes cropped thermal images of two material groups:

**Insulators**
- Nylon
- Acrylic
- Pine

**Conductors**
- Steel
- Copper
- Aluminum

For each image, the script converts the image to grayscale and computes the average pixel intensity across each row. This creates an intensity profile that shows how the thermal image changes across the sample.

The project also calculates thermal resistance and heat transfer rate using material properties and measured temperature differences.

## Methods

The analysis includes:

- Loading cropped FLIR thermal images into MATLAB
- Converting RGB thermal images to grayscale
- Computing row-wise average intensity profiles
- Plotting conductor and insulator intensity profiles
- Calculating thermal resistance using the conduction model
- Estimating heat transfer rate from measured temperature differences
- Comparing conductor and insulator behavior using both image data and theoretical calculations

## Engineering Model

Thermal resistance was calculated using:

```matlab
R = L / (k * A)
