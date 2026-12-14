# 🌱 StartSmall

**Small steps. Meaningful progress.**

## Project Overview

StartSmall is an iOS productivity application designed to help users who struggle with procrastination, overwhelming tasks, or difficulty getting started. Instead of focusing on large to-do lists, StartSmall encourages users to break tasks into smaller, manageable steps and focus on one action at a time.

Developed as a final project for CPSC 411 – Mobile Application Development at California State University, Fullerton.

## Main Features

- **Task Management:** Create, edit, view, and delete tasks.
- **Task Breakdown:** Divide larger tasks into smaller, manageable action steps.
- **AI Assistance:** Generate suggested action steps using Google Gemini.
- **Progress Tracking:** Mark individual steps as completed and visualize progress.
- **Next Step:** Automatically identify the next unfinished action step.
- **Focus Timer:** Start, pause, and reset customizable focus sessions ranging from 1 to 60 minutes.
- **Gentle Reminders:** Schedule daily local notifications.
- **Multiple Task Selection:** Select individual, multiple, or completed tasks for deletion.
- **Data Persistence:** Save tasks and progress locally between application sessions.

## Technologies Used

- Swift
- SwiftUI
- UIKit and Storyboards
- Combine
- UserDefaults
- Codable
- UserNotifications
- Google Gemini API

## Application Architecture

The application was initially developed using UIKit and later reimplemented using SwiftUI.

### Data Models

- `SmallTask`: Stores task information, notes, and action steps.
- `SmallStep`: Stores individual step information and completion status.

### Data Management

- `StartSmallTaskStore`: Manages task creation, editing, deletion, completion, and local storage.
- `UserDefaults`: Provides local data persistence.
- `JSONEncoder` and `JSONDecoder`: Convert task information for storage and retrieval.

### User Interface

- `StartSmallRootView`: Serves as the main SwiftUI entry point.
- `SceneDelegate`: Launches the SwiftUI interface.
- `SmallColors`: Maintains a consistent color scheme throughout the application.

### Additional Services

- AI service for generating suggested action steps.
- Local notification service for scheduling reminders.
- Combine Timer publisher and `.onReceive` for updating the focus countdown.

## Application Screens

1. Home Screen
2. My Tasks
3. Create Task
4. Task Details
5. Edit Task
6. Focus Time
7. Gentle Reminders

## Installation and Setup

### Requirements

- macOS
- Xcode with a compatible iOS SDK
- An iPhone simulator or compatible physical iPhone
- Internet connection for AI functionality
- Valid Google Gemini API key for AI functionality

### Running the Application

1. Clone or download this repository.
2. Open `StartSmall.xcodeproj` in Xcode.
3. Select an available iPhone simulator.
4. Press the Run button or use Command + R.
5. The application will build and launch on the selected device.

### AI Configuration

To use the AI-assisted task breakdown feature:

1. Obtain a Gemini API key from Google AI Studio.
2. Locate the `keys.swift` file.
3. Replace the placeholder value for `geminiApiKey` with API key.
4. Build and run the application again.

## Design Philosophy

StartSmall focuses on simplicity, accessibility, and reducing the feeling of being overwhelmed. The interface uses calming green and beige colors, consistent layouts, visible progress indicators, and short focus sessions to encourage users to get started without unnecessary pressure.

## Current Limitations

- Task information is stored locally rather than synchronized across devices.
- AI-assisted functionality requires an internet connection and a valid API key.
- Notification functionality depends on user authorization.

## Future Improvements

- Cross-device synchronization
- Home screen widgets
- Expanded progress statistics
- Additional personalization options
- Improved accessibility features
- Android compatibility

## Developers

- Alyssa Martinez
- Marta Medvedieva

## Course Information

**Course:** CPSC 411 – Mobile Application Development

**University:** California State University, Fullerton

**Semester:** Fall 2026

**Project:** Final Application Submission
