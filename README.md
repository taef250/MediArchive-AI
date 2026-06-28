<div align="center">

# MediArchive

**AI-Powered Medical Record Archiving & Diabetes Diagnosis Support**

[![Python](https://img.shields.io/badge/Python-3.x-3776AB?logo=python&logoColor=white)](https://python.org)
[![Flask](https://img.shields.io/badge/Flask-Framework-000000?logo=flask&logoColor=white)](https://flask.palletsprojects.com)
[![MySQL](https://img.shields.io/badge/MySQL-MariaDB-4479A1?logo=mysql&logoColor=white)](https://mariadb.org)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-ML-F7931E?logo=scikit-learn&logoColor=white)](https://scikit-learn.org)
[![Streamlit](https://img.shields.io/badge/Streamlit-Standalone_App-FF4B4B?logo=streamlit&logoColor=white)](https://streamlit.io)

*Graduation Project · 2025*

</div>

-----

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [AI Model & CDSS](#ai-model--cdss)
- [Medical Chatbot](#medical-chatbot)
- [Technologies Used](#technologies-used)
- [Database](#database)
- [Project Structure](#project-structure)
- [Installation](#installation)
- [Running the Application](#running-the-application)
- [Future Improvements](#future-improvements)
- [License](#license)

-----

## Overview

**MediArchive** is a full-stack web application that centralises medical record management and integrates AI-powered clinical decision support for diabetes risk assessment. It was developed as a graduation project and targets three distinct user roles: **Admin**, **Doctor**, and **Patient**, each with a dedicated portal and access level.

Doctors can receive connection requests from patients, build and manage comprehensive medical records, and invoke a trained machine learning model from within the platform to generate a diabetes risk classification with a confidence score. Patients can browse available doctors, request a care connection, review their own medical history, and interact with an AI medical assistant chatbot. Administrators oversee user registration, approve or reject incoming doctor accounts, manage all users, and can create additional administrator accounts.

The machine learning component is delivered as a complete pipeline: from raw dataset through preprocessing, exploratory data analysis, initial model training (SVM and Random Forest), class-imbalance correction with SMOTE, comparative evaluation, and final model serialisation. The resulting SVM model is loaded at runtime by the Flask application to power the in-app Clinical Decision Support System (CDSS). A separate Streamlit interface also exposes the same model for standalone use.

-----

## Features

### Authentication & Access Control

- Role-aware login: users select Admin, Doctor, or Patient before entering credentials
- Registration uses a two-step flow: role selection, then account details
- Passwords are hashed with **scrypt** via Werkzeug
- Doctor accounts carry an `is_approved` flag that defaults to `0`; a doctor cannot access the platform until an admin approves their registration
- All sessions are managed server-side via Flask sessions

### Admin Portal

- View all registered users in a table showing role, active status, and approval state
- Toggle a user’s active status, edit their details, or delete their account
- Approve or reject pending doctor registrations from a dedicated requests table
- Create new administrator accounts directly from the dashboard using the Add New Administrator form

### Doctor Portal

- Dashboard summary cards: **Total Patients**, **Medical Records**, **AI Predictions**
- Receive patient connection requests and accept or reject them; accepted patients are linked to the doctor via the `doctor_id` foreign key in the `patients` table
- Create and manage complete medical records for connected patients, covering vitals, lab values, physical measurements, clinical notes, treatment plan, and follow-up date
- Run the CDSS diabetes risk prediction for any patient; each result is stored against the corresponding medical record with a confidence score

### Patient Portal

- Browse a searchable list of available doctors and send a connection request
- View personal medical history, last diagnosis, medication count, and next test date
- Access the AI medical assistant chatbot directly from the patient portal

### Clinical Decision Support System (CDSS)

- Diabetes risk prediction form embedded in the doctor’s workflow
- Accepts: Age, BMI, Blood Pressure, Glucose Level, HbA1c, Smoking History, Hypertension flag, Heart Disease flag
- Returns a categorical risk label (e.g., `Very High Risk`, `Very Low Risk`) and a float confidence score between 0 and 1
- Every prediction run is persisted in the `cdss_results` table, linked to the patient’s medical record, with a timestamp

### Medical Records

Each record captures a complete clinical visit:

- **Vitals:** temperature, heart rate, blood pressure, respiratory rate
- **Lab values:** HbA1c, blood glucose, cholesterol, triglycerides
- **Physical measurements:** weight, height, waist circumference, BMI
- **Clinical fields:** chief complaint, symptoms duration, smoking history, hypertension, heart disease
- **Doctor-authored fields:** diagnosis notes, treatment plan, follow-up date, family history
- **Model output:** `diabetes_prediction` label stored alongside the doctor’s own `doctor_diagnosis`

### Medical Chatbot

- Available from both the doctor and patient portals
- Handles medical inquiries in **Arabic and English**
- Every conversation turn is logged in the `chatbot_logs` table with the user ID, message, response, and timestamp

-----

## AI Model & CDSS

The ML pipeline is structured as five sequential stages, each in its own numbered folder:

|Stage|Folder                           |Purpose                                                                                           |
|-----|---------------------------------|--------------------------------------------------------------------------------------------------|
|1    |`ML/0.Dataset/`                  |Raw diabetes prediction dataset and a cleaned version                                             |
|2    |`ML/1.preprocess_And_EDA/`       |Exploratory data analysis, data cleaning, and feature inspection                                  |
|3    |`ML/2.Model/`                    |Initial SVM and Random Forest training; AUC curves and confusion matrices saved                   |
|4    |`ML/3.Model_After_solve_problem/`|Class imbalance corrected with SMOTE; both models retrained; before/after distribution plots saved|
|5    |`ML/4.Result/`                   |Final SVM model serialised as `svm_linear_model_smote.sav`; evaluation results exported to Excel  |

The production model (`svm_linear_model_smote.sav`) is the SVM trained after SMOTE balancing. It is loaded at runtime by the Flask app to serve predictions through the CDSS form.

A standalone **Streamlit application** (`ML/5.APP/app.py`) provides an independent interface for running the same model outside the web application.

-----

## Medical Chatbot

The chatbot is accessible from both the doctor and patient portals. Based on the conversation data stored in `chatbot_logs`, the assistant:

- Responds in both **Arabic and English**
- Handles greetings, symptom descriptions, and general medical questions
- Identifies itself as a medical AI assistant to users
- Logs every exchange — user ID, question, answer, and timestamp — for audit purposes

-----

## Technologies Used

### Web Application

|Layer            |Technology       |
|-----------------|-----------------|
|Backend          |Python, Flask    |
|Templating       |Jinja2           |
|Frontend         |HTML5, CSS3      |
|Password security|Werkzeug (scrypt)|
|Database         |MySQL / MariaDB  |

### Machine Learning

|Component          |Technology                       |
|-------------------|---------------------------------|
|Data processing    |Pandas, NumPy                    |
|Models             |Scikit-learn — SVM, Random Forest|
|Class imbalance    |imbalanced-learn (SMOTE)         |
|Model serialisation|pickle / joblib                  |
|Standalone ML UI   |Streamlit                        |
|Results export     |OpenPyXL (`.xlsx`)               |

-----

## Database

**Engine:** MariaDB 10.4.25 (MySQL-compatible)  
**Character set:** `utf8mb4` — full Unicode, required for Arabic text storage  
**Database name:** `dataa`

### Entity Relationships

```
users ──< patients >── users (as doctor)
              │
              └──< medical_records >──< cdss_results

users ──< chatbot_logs
```

### Tables

#### `users`

The central authentication and role table.

|Column       |Type        |Notes                                 |
|-------------|------------|--------------------------------------|
|`id`         |INT         |Primary key, auto-increment           |
|`name`       |VARCHAR(100)|Display name                          |
|`email`      |VARCHAR(100)|Unique; used as the login identifier  |
|`password`   |VARCHAR(255)|scrypt-hashed via Werkzeug            |
|`role`       |ENUM        |`admin`, `doctor`, or `patient`       |
|`is_active`  |TINYINT(1)  |Account enabled flag; default `1`     |
|`is_approved`|TINYINT(1)  |Doctor registration gate; default `0` |
|`specialty`  |VARCHAR(100)|Optional; intended for doctor accounts|

#### `patients`

Links patient users to their assigned doctor and stores demographic data.

|Column         |Type|Notes                                         |
|---------------|----|----------------------------------------------|
|`id`           |INT |Primary key                                   |
|`user_id`      |INT |FK → `users.id` (CASCADE DELETE)              |
|`doctor_id`    |INT |FK → `users.id` (SET NULL on delete)          |
|`date_of_birth`|DATE|Used to compute age dynamically in the ML view|
|`gender`       |ENUM|`male`, `female`, `other`                     |

#### `medical_records`

One row per clinical visit. Stores all vitals, lab values, physical measurements, clinical narrative fields, the ML-generated `diabetes_prediction` label, the doctor’s own `doctor_diagnosis`, `treatment_plan`, and `follow_up_date`.

Foreign key: `patient_id` → `patients.id` (CASCADE DELETE)

#### `cdss_results`

Stores every CDSS prediction run against a medical record.

|Column      |Type       |Notes                                      |
|------------|-----------|-------------------------------------------|
|`id`        |INT        |Primary key                                |
|`record_id` |INT        |FK → `medical_records.id` (CASCADE DELETE) |
|`prediction`|VARCHAR(20)|e.g., `"Very High Risk"`, `"Very Low Risk"`|
|`confidence`|FLOAT      |Model confidence score, range 0.0–1.0      |
|`created_at`|DATETIME   |Auto-set to current timestamp on insert    |

#### `chatbot_logs`

Persists every chatbot conversation turn.

|Column      |Type    |Notes                           |
|------------|--------|--------------------------------|
|`id`        |INT     |Primary key                     |
|`user_id`   |INT     |FK → `users.id` (CASCADE DELETE)|
|`question`  |TEXT    |The user’s message              |
|`answer`    |TEXT    |The chatbot’s response          |
|`created_at`|DATETIME|Timestamp of the exchange       |

### View: `patient_ml_data`

A SQL view that joins `patients` and `medical_records`, computes the patient’s **age** dynamically using `TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())`, and selects only the **most recent** medical record per patient (ordered by `created_at DESC LIMIT 1`).

The resulting columns — `gender`, `age`, `hypertension`, `heart_disease`, `smoking_history`, `bmi`, `HbA1c_level`, `blood_glucose_level` — form the ready-to-use feature set for the CDSS model.

-----

## Project Structure

```
MediArchive/
│
├── app.py                              # Main Flask app — routes, auth, CDSS, chatbot
│
├── static/
│   ├── css/
│   │   └── style.css                   # Global stylesheet for all templates
│   └── images/
│       ├── logo.jpg
│       ├── chart-doctor.png
│       ├── doctor-contact.png
│       └── doctor-illustration.png
│
├── templates/
│   ├── index.html                      # Public landing page
│   ├── login.html                      # Role-selector and login form
│   ├── signup.html                     # Two-step registration
│   ├── admin_dashboard.html            # User management, doctor approval
│   ├── doctor_dashboard.html           # Stats, patient requests, patient list
│   ├── patient_dashboard.html          # Medical history, available doctors
│   └── chatbot.html                    # AI chatbot interface
│
└── ML/
    ├── 0.Dataset/
    │   ├── diabetes_prediction_dataset.csv   # Original raw dataset
    │   ├── data_replaced.csv                 # Cleaned / preprocessed dataset
    │   └── readme.txt                        # Dataset notes
    │
    ├── 1.preprocess_And_EDA/
    │   └── First_code.py                     # EDA and data preparation
    │
    ├── 2.Model/
    │   ├── Random Forest.py                  # Random Forest — initial training
    │   ├── SVM.py                            # SVM — initial training
    │   ├── svm_linear_model.pkl              # Serialised initial SVM (pre-SMOTE)
    │   ├── AUC Random Forest.png
    │   ├── AUC SVM.png
    │   ├── CM Random Forest.png
    │   └── CM SVM.png
    │
    ├── 3.Model_After_solve_problem/
    │   ├── Random Forest After Solve Imblance Problem.py
    │   ├── SVM after solve implance problem.py
    │   ├── befor smote.png                   # Class distribution before SMOTE
    │   ├── after smote.png                   # Class distribution after SMOTE
    │   ├── AUC RF after smote.png
    │   ├── AUC SVM after balance.png
    │   ├── CM RF after smote.png
    │   └── CM SVM after balance.png
    │
    ├── 4.Result/
    │   ├── svm_linear_model_smote.sav        # ← Production model (SVM + SMOTE)
    │   └── Result Dataset.xlsx               # Comparative evaluation results
    │
    └── 5.APP/
        ├── app.py                            # Standalone Streamlit prediction app
        └── streamlit run command.txt         # Launch command used during development
```

-----

## Installation

### Prerequisites

- Python 3.8 or higher
- MySQL or MariaDB running locally (e.g., via XAMPP)
- phpMyAdmin or the MySQL CLI for database setup

### 1. Clone the repository

```bash
git clone https://github.com/your-username/MediArchive.git
cd MediArchive
```

### 2. Create and activate a virtual environment

```bash
python -m venv venv

# macOS / Linux
source venv/bin/activate

# Windows
venv\Scripts\activate
```

### 3. Install dependencies

> **Note:** The project does not include a `requirements.txt`. Install the required packages manually:

```bash
pip install flask \
            scikit-learn \
            pandas \
            numpy \
            imbalanced-learn \
            streamlit \
            joblib \
            openpyxl \
            PyMySQL \
            flask-mysqldb
```

### 4. Set up the database

Start your MySQL / MariaDB server, then run:

```bash
# Create the database
mysql -u root -p -e "CREATE DATABASE dataa;"

# Import schema and seed data
mysql -u root -p dataa < dataa.sql
```

Or via phpMyAdmin: create a database named `dataa`, then use **Import** to load `dataa.sql`.

### 5. Configure the database connection

Open `app.py` and update the following settings to match your local environment:

```python
app.config['MYSQL_HOST']     = 'localhost'
app.config['MYSQL_USER']     = 'root'
app.config['MYSQL_PASSWORD'] = ''       # your MySQL password
app.config['MYSQL_DB']       = 'dataa'
```

-----

## Running the Application

### Flask Web Application

```bash
python app.py
```

Open your browser at: **`http://127.0.0.1:5000`**

**Seeded accounts** (from the SQL dump):

|Role   |Email                      |
|-------|---------------------------|
|Admin  |`admin@gmail.com`          |
|Doctor |`mahmoodrahal997@gmail.com`|
|Patient|`alaa@gmail.com`           |


> Passwords are stored as scrypt hashes. To use these accounts, either reset the password through the application or re-register with a new account using the sign-up flow.

-----

### Standalone Streamlit ML App

```bash
cd ML/5.APP
python -m streamlit run app.py
```

Streamlit will open automatically at: **`http://localhost:8501`**

-----

## Future Improvements

- **Add `requirements.txt`** — Dependency management is currently absent, making setup harder than it needs to be
- **Use environment variables** — Database credentials and the Flask secret key should be loaded from a `.env` file rather than hardcoded in `app.py`
- **Complete the doctor specialty field** — The `specialty` column exists in the `users` table but is unpopulated in the current seed data; surfacing it in the doctor profile and directory would improve usability
- **Implement the password reset flow** — The login page includes a “Forgot password?” link whose backend handling is not confirmed in the source
- **Add server-side input validation** — Numeric ranges for vitals and lab values should be validated before insertion into `medical_records`
- **Add pagination** — The patient list and record history tables need server-side pagination to remain usable at scale
- **PDF report export** — Allow doctors and patients to download medical records as formatted PDF documents
- **Real-time notifications** — Trigger alerts for new patient connection requests, high-risk CDSS results, and upcoming follow-up dates
- **Write a test suite** — No tests are present; adding `pytest` coverage for routes, model inference, and database operations would improve reliability
- **Dockerise the stack** — A `docker-compose.yml` packaging the Flask app and MySQL together would remove the manual setup requirement
- **Production deployment** — Replace the Flask development server with Gunicorn, add HTTPS, and harden session configuration before any public deployment

-----

## License

No license file was found in the project. If you intend to publish this repository publicly, add an appropriate open-source license — for example [MIT](https://choosealicense.com/licenses/mit/) or [Apache 2.0](https://choosealicense.com/licenses/apache-2.0/).

-----

<div align="center">
  <sub>MediArchive · Graduation Project · 2025</sub>
</div>