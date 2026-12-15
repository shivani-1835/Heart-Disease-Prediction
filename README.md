# Heart Disease Prediction System

A machine learning-powered healthcare application that predicts cardiovascular disease risk from clinical health parameters. The system combines a **Random Forest** classification model served via a **Python Flask API** with a cross-platform **Flutter** mobile interface for real-time risk assessment.

## Overview
Early detection of heart disease is critical for timely medical intervention. This application allows users and healthcare practitioners to enter key clinical metrics and receive an instant preliminary risk assessment.

## Key Features
- **Machine Learning Prediction:** Uses a Random Forest classifier trained on patient diagnostic data with SMOTE class balancing, missing-value imputation, and feature importance selection.
- **REST API Backend:** Lightweight Python Flask backend (`backend_ml`) that preprocesses incoming patient metrics and returns real-time prediction results.
- **Cross-Platform Mobile App:** Clean, intuitive Flutter interface (`lib`) for entering medical parameters and viewing clear positive/negative risk outcomes.

## Clinical Parameters Analyzed
- Age & Gender
- Resting Blood Pressure (`trestbps`) & Serum Cholesterol (`chol`)
- Chest Pain Type (`cp`) & Fasting Blood Sugar (`fbs`)
- Resting Electrocardiogram Results (`restecg`)
- Maximum Heart Rate Achieved (`thalach`) & Exercise-Induced Angina (`exang`)
- ST Depression (`oldpeak`), ST Slope (`slope`), Major Vessels (`ca`), and Thalassemia (`thal`)

## Tech Stack
- **Frontend:** Flutter, Dart
- **Backend:** Python, Flask
- **Machine Learning:** Scikit-learn (Random Forest), Pandas, NumPy, Imbalanced-learn (SMOTE)

## Project Structure
```text
├── backend_ml/       # Python ML model, training/preprocessing scripts, and Flask API
├── lib/              # Flutter mobile app UI and API integration screens
├── web/              # Flutter web support files
└── pubspec.yaml      # Flutter dependencies and project configuration
