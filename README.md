# X0 – Clinic Visit Log

A Flutter-based clinic visit logging system that helps students submit clinic visits and allows nurses to monitor and manage the waiting queue.

## 1. Project Overview

X0 – Clinic Visit Log is a web-based application developed to make recording and monitoring student clinic visits more organized.

Students can submit their clinic visits by entering their student ID and describing their symptoms. The system automatically records the date and time of each submission.

Nurses can view submitted visits, monitor waiting and attended visits, mark visits as attended, and delete visit entries when necessary.

**Intended Users:**
- Students who need to log a clinic visit.
- Nurses who manage and monitor the clinic queue.

## 2. Project Objectives

- Provide a simple way for students to submit clinic visits.
- Automatically record the date and time of each visit.
- Allow nurses to monitor waiting and attended visits.
- Make visit status updates easier to manage.
- Store and retrieve clinic visit information using Firebase Cloud Firestore.

## 3. Student Information

- **Name:** Ryan Acebedo
- **Course:** Bachelor of Science in Information Technology (BSIT)
- **Year and Section:** 3rd Year – G01
- **Workstation Number:** 10

## 4. Features

### Student Features
- Submit a clinic visit using a student ID and symptom description.
- Automatically record the visit timestamp.
- View recent clinic visit entries.
- Receive notifications when a submission succeeds or fails.
- Validate required fields before submission.

### Nurse Features
- View all submitted clinic visits.
- Monitor waiting and attended visits separately.
- View the number of waiting and attended visits.
- Mark a visit as attended.
- Delete a visit after confirmation.
- Receive notifications when an action succeeds or fails.

### General Features
- Real-time updates through Firebase Cloud Firestore.
- Organized student and nurse screens.
- Reusable visit card component.
- Responsive interface elements.

## 5. Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Application framework and user interface |
| Dart | Main programming language |
| Firebase Core | Firebase initialization |
| Cloud Firestore | Cloud database for clinic visit records |
| Visual Studio Code | Development environment |
| Git | Version control |
| GitHub | Source code repository |
| Microsoft Edge | Web application testing |

## 6. Software Design

### Architecture

The application follows a layered, component-based structure with separation of concerns. Each part has a specific responsibility.

**Project Structure:**

```text
lib/
├── main.dart
├── firebase_options.dart
├── models/
│   └── clinic_visit.dart
├── services/
│   └── firestore_service.dart
├── screens/
│   ├── student_visit_screen.dart
│   └── nurse_queue_screen.dart
└── widgets/
    └── visit_card.dart
```

### Main Components

- **main.dart** – Initializes Firebase, configures the application theme, and manages navigation between the student and nurse screens.
- **clinic_visit.dart** – Defines the ClinicVisit model and handles conversion between Dart objects and Firestore data.
- **firestore_service.dart** – Handles database operations such as adding, retrieving, updating, deleting, and seeding visit records.
- **student_visit_screen.dart** – Provides the student visit submission form and displays recent visits.
- **nurse_queue_screen.dart** – Displays waiting and attended visits and provides nurse queue management actions.
- **visit_card.dart** – Reusable widget for displaying clinic visit information and available actions.

### Object-Oriented Programming Principles

- **Encapsulation** – The ClinicVisit class groups related visit information and its conversion methods.
- **Abstraction** – FirestoreService hides database operation details from the user interface.
- **Reusability** – VisitCard is reused to display clinic visit information.
- **Separation of Concerns** – Database operations, data models, and user interface components are organized separately.
- **Composition** – The application combines screens, services, models, and reusable widgets to build the complete system.

The project uses a component-based structure and does not claim a formal MVC or MVVM implementation.

### Data Flow

1. A student enters a student ID and symptom description.
2. The application validates the required fields.
3. FirestoreService saves the visit to the `clinic_visits` collection.
4. The nurse queue listens for database changes and displays updated records.
5. The nurse can mark a visit as attended or delete an entry.
6. Firestore updates are reflected in the application through real-time streams.

## 7. Installation and Setup Instructions

### Requirements

- Git
- Flutter SDK
- Dart SDK (included with Flutter)
- Visual Studio Code or another code editor
- Microsoft Edge or Google Chrome
- Internet connection

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/ryaaanzi/CSIT284-Capstone-Acebedo.git
```

**2. Open the project folder**

```bash
cd CSIT284-Capstone-Acebedo/capstone-acebedo
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Check the Flutter installation**

```bash
flutter doctor
```

**5. Run the application using Microsoft Edge**

```bash
flutter run -d edge
```

Alternatively, if Google Chrome is installed:

```bash
flutter run -d chrome
```

### Firebase Configuration

The project uses Firebase Core and Cloud Firestore.

The Firebase configuration file is located at:

```text
lib/firebase_options.dart
```

To run the application with another Firebase project, configure the appropriate Firebase project and update the application configuration.

The Firestore database must also be configured with suitable security rules and access permissions.

## 8. Screenshots

### Student Visit Submission Screen

Students can submit clinic visits by entering their student ID and symptom description.

![Student Visit Screen](capstone-acebedo/screenshots/student-visit.png)

### Nurse Queue Screen

Nurses can monitor waiting and attended visits through the queue dashboard.

![Nurse Queue Screen](capstone-acebedo/screenshots/nurse-queue.png)

### Successful Visit Submission

The application displays a confirmation after a visit has been submitted successfully.

![Successful Visit Submission](capstone-acebedo/screenshots/visit-submitted.png)

### Attended Visit

Nurses can mark a submitted visit as attended, updating its status in the queue.

![Attended Visit](capstone-acebedo/screenshots/attended-visit.png)

### Delete Confirmation

The application asks for confirmation before deleting a clinic visit record.

![Delete Confirmation](capstone-acebedo/screenshots/delete-confirmation.png)
```

## 9. Known Limitations

- The application does not currently include user login or authentication.
- The system records student IDs and symptom descriptions but does not maintain detailed medical records.
- Medicine inventory management is not included.
- The application uses sample clinic visit records for demonstration and testing.
- Firebase security rules must be configured appropriately before production use.
- The current Firestore test-mode rules are temporary and are not suitable for a production deployment.

**Privacy Note:** Only dummy data should be used for demonstrations and testing. Do not enter real student or sensitive medical information while the database is using temporary test-mode access rules.

## 10. Future Improvements

- Add user authentication and role-based access for students and nurses.
- Implement stronger Firestore security rules.
- Add search and filtering for clinic visit records.
- Improve input validation and error handling.
- Add visit history reports and data export.
- Improve deployment and production readiness.

## 11. Conclusion

X0 – Clinic Visit Log provides a simple way to record student clinic visits and manage the clinic waiting queue. Through Flutter and Firebase Cloud Firestore, the application demonstrates real-time data handling, object-oriented programming principles, reusable components, and separation of concerns.

The project can be further improved through additional security, authentication, and reporting features.