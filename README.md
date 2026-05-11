
# Smart Health Monitoring App

A Flutter multi-page application that simulates a simple smart health monitoring system. This project demonstrates Flutter navigation concepts such as Navigator stack, data passing between screens, and returning results from routes.

# Lab Objectives

This project was developed to practice and understand:

- Navigator stack (`push` and `pop`)
- Multi-page Flutter application development
- Passing data between screens
- Receiving returned results from routes
- Using named routes for navigation
- Basic UI design with Flutter widgets



# App Navigation Flow

Dashboard → Heart Rate Page → Details Page → Feedback Page → Back to Dashboard


# Features

# Dashboard Page
- Displays welcome message
- Button to check heart rate
- Shows returned feedback result

# Heart Rate Page
- Displays dummy heart rate (78 BPM)
- Navigate to details page

# Details Page
- Receives and displays heart rate data
- Navigate to feedback page

# Feedback Page
- User can choose:
  - Good
  - Bad
- Returns selected feedback to dashboard



# Widgets Used

- `MaterialApp`
- `Scaffold`
- `AppBar`
- `Column`
- `Text`
- `Icon`
- `ElevatedButton`
- `SizedBox`



# Navigation Concepts Used

# Navigator.push()
Used to move from one page to another.

# Navigator.pop()
Used to return back with data.

# Named Routes
Implemented for easier route management.

# Passing Data
Heart rate value is passed using constructor parameters.

# Returning Data
Feedback result is returned using `Navigator.pop(context, result)`.


# Project Structure


lib/
 └── main.dart


# Author

**Azizulhaq Halimi**


