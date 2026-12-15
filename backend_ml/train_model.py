import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import classification_report, accuracy_score, confusion_matrix
from imblearn.over_sampling import SMOTE
import joblib

# Load dataset
df = pd.read_csv("heart.csv")

# -----------------------------------------
# 1. Data Preprocessing
# -----------------------------------------

# Check and drop missing values (you can use imputation instead if desired)
df = df.dropna()

# Features and target
X = df.drop("target", axis=1)
y = df["target"]

# Check the distribution of the target variable
print("Class distribution in the dataset:")
print(y.value_counts())

# -----------------------------------------
# 2. Handle Class Imbalance with SMOTE
# -----------------------------------------

# Apply SMOTE to balance the dataset
smote = SMOTE(random_state=42)
X_resampled, y_resampled = smote.fit_resample(X, y)

# -----------------------------------------
# 3. Train/Test Split
# -----------------------------------------

X_train, X_test, y_train, y_test = train_test_split(X_resampled, y_resampled, test_size=0.2, random_state=42)

# -----------------------------------------
# 4. Hyperparameter Tuning and Model Training
# -----------------------------------------

# Train the RandomForestClassifier with class weights and hyperparameters
model = RandomForestClassifier(n_estimators=200, max_depth=10, random_state=42, class_weight='balanced')
model.fit(X_train, y_train)

# -----------------------------------------
# 5. Model Evaluation
# -----------------------------------------

# Predict on the test set
y_pred = model.predict(X_test)

# Print classification report for detailed performance metrics
print("Test Set Performance Metrics:")
print(classification_report(y_test, y_pred))

# Calculate additional metrics (accuracy, confusion matrix)
accuracy = accuracy_score(y_test, y_pred)
tn, fp, fn, tp = confusion_matrix(y_test, y_pred).ravel()
specificity = tn / (tn + fp)

print(f"Accuracy    : {accuracy:.4f}")
print(f"Specificity : {specificity:.4f}")

# -----------------------------------------
# 6. Save the Model and Selected Features
# -----------------------------------------

# Save the trained model
joblib.dump(model, "heart_disease_model.pkl")

# Save the selected features (you can choose to save all features or the important ones)
joblib.dump(X.columns.tolist(), "selected_features.pkl")

print("Model and features saved successfully!")
