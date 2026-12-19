# Flutter ArcGIS Map Demo

A mobile GIS demo built with Flutter and the official ArcGIS Maps SDK for Flutter to explore the integration of mobile applications with geographic information systems.

## Features

- Display an interactive Esri topographic basemap.
- Connect to public ArcGIS REST services.
- Configure the initial map viewpoint using geographic coordinates and scale.
- Display geographic features using a Feature Layer.
- Identify and highlight features when tapped.
- Retrieve and display feature attributes in a dialog.
- Handle map loading and feature identification errors.

## Technologies

- Flutter & Dart
- ArcGIS Maps SDK for Flutter
- ArcGIS REST Services
- Esri Basemaps
- WGS 84 Spatial Reference

## Screenshots

| Interactive Map | Feature Identification |
| :---: | :---: |
| <img src="screenshots/map_view.jpeg" width="300"> | <img src="screenshots/feature_details.jpeg" width="300"> |

## How It Works

The application loads an Esri basemap and connects to a public ArcGIS service containing US city features.

When a user taps a city, the application identifies the selected feature, highlights it, and displays its available attributes, including its name, state, and population recorded in 2000.

## Project Purpose

This personal learning project demonstrates foundational GIS development concepts and the integration of spatial data into Flutter applications.

## Note

This is a development demo using public sample services and a developer-use SDK license. It is not intended for production use.
