# MATLAB-Based GPS Repeater and GNSS Signal Processing Project

## Project Overview

This repository contains a **MATLAB-based GPS repeater and GNSS signal-processing project** developed as an electrical and electronics engineering graduation project. The main objective is to study how recorded GPS/GNSS signals can be imported, analyzed and processed in software, while building a reproducible experimental workflow for GPS signal reception and repeater-oriented research.

The software implementation is based on the **SoftGNSS** processing structure and works with recorded intermediate-frequency or I/Q sample data. MATLAB routines are used to initialize the receiver settings, inspect the input signal, perform satellite acquisition and tracking, decode navigation information and generate positioning-related outputs. The project therefore provides a software-defined environment for examining the principal stages of a GPS receiver chain and evaluating signal-processing behavior before integration with RF hardware.

This repository currently represents the **software and experimental signal-processing side** of the project. It should not be interpreted as a certified commercial GNSS repeater or as proof of live over-the-air retransmission performance. Real RF operation requires suitable antennas, filtering, gain control, isolation, regulatory compliance and dedicated hardware validation.

## Main Objectives

- Process recorded GPS/GNSS IF or I/Q data in MATLAB.
- Examine satellite acquisition, tracking and navigation-data processing stages.
- Provide a repeatable software workflow for GPS repeater-oriented experiments.
- Support analysis of receiver settings, signal quality and positioning outputs.
- Create a foundation for future integration with SDR and RF front-end hardware.

## Repository Content

The main project files are located in the `SoftGNSS-master` directory. This directory contains MATLAB scripts, receiver initialization files, acquisition and tracking functions, navigation-processing modules, configuration files and supporting documentation.

## Academic and Experimental Use

This project was prepared for educational, research and engineering-development purposes. GNSS repeaters and retransmission systems may be subject to national spectrum regulations and operational restrictions. Any RF transmission or field implementation must be performed only with appropriate authorization, shielding, test procedures and legal compliance.

## Attribution

Parts of the software are derived from the open-source **SoftGNSS** project and its subsequent adaptations. Original author, copyright and licence information contained in the upstream files must be preserved.

## Author

**Cem Sondur**  
Electrical and Electronics Engineering  
MATLAB, GNSS, RF and signal-processing development
