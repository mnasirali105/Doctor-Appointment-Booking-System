# Doctor-Appointment-Booking-System
A menu-driven Doctor Appointment Booking System developed for a Computer Organization and Assembly Language practical project.
# Doctor Appointment Booking System

## COAL Practical Project

**Student Name:** Muhammad Nasir  
**Roll Number:** 20  
**University:** University of Layyah  
**Department:** Computer Science  
**Semester:** 5th  
**Subject:** Computer Organization and Assembly Language (COAL)  
**Submitted To:** Muhammad Hafiz Arshad

## Project Overview

The Doctor Appointment Booking System is a menu-driven application designed to simulate appointment management in a healthcare clinic.

The system allows users to view available doctors, select appointment times, enter patient names, book appointments, view booking records, and cancel appointments.

## Main Features

- View doctors and their specializations.
- View available appointment time slots.
- Book appointments using patient names.
- Store multiple patient appointments.
- Generate a unique appointment ID for each booking.
- Display all active appointments.
- Cancel appointments using their IDs.
- Prevent double-booking the same doctor at the same time.
- Validate user input.

## Available Doctors

| Doctor Specialization | Consultation Fee |
|---|---:|
| General Physician | Rs 500 |
| Dentist | Rs 700 |
| Eye Specialist | Rs 600 |
| Child Specialist | Rs 800 |
| Skin Specialist | Rs 900 |

## Appointment Time Slots

1. 10:00 AM
2. 11:00 AM
3. 12:00 PM
4. 02:00 PM

## Technologies Used

- Windows PowerShell for the interactive appointment system.
- Windows command script (`.cmd`) for launching the application.
- Separate 8086 Assembly (`.asm`) source for educational study.
- Visual Studio Code for editing and terminal execution.

## How to Run the Project

1. Download or clone the GitHub repository.
2. Extract the files if downloaded as a ZIP.
3. Open the project folder in Visual Studio Code on Windows.
4. Select **Terminal → New Terminal**.
5. Enter the following command:

`.\RUN_IN_VSCODE.cmd`

6. Choose a menu option and follow the instructions.

## Main Menu

1. View Doctors
2. View Available Time Slots
3. Book Appointment
4. View All Appointments
5. Cancel Appointment
6. Exit

## How the System Works

When the user chooses Book Appointment, the program asks for the patient's name, doctor, and appointment time.

The system checks whether that doctor is already booked at the selected time.

If the slot is available, it creates an appointment record with a unique ID. Otherwise, it displays a booking-conflict message.

The user can view active bookings or cancel a booking using its appointment ID.

## Learning Outcomes

This project demonstrates:

- Menu-driven programming
- Variables and data handling
- Loops and conditional statements
- User input validation
- Basic record management
- Appointment scheduling logic
- Arithmetic operations
- Input and output handling

## Project Limitations

- This is an educational simulation, not a real hospital management platform.
- Appointment data is stored only during the current session.
- Records are cleared when the application closes.
- The interactive Windows application uses PowerShell. The separate 8086 Assembly source requires a compatible 8086 execution environment and is not executed by the Windows launcher.

## Conclusion

The Doctor Appointment Booking System demonstrates basic appointment scheduling and management through a simple interactive interface. It provides practical experience with program control flow, input handling, validation, and booking management.

**Developed for academic purposes at the University of Layyah.**
