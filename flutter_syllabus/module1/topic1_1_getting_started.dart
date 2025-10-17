/// Module 1: Introduction to Flutter and Dart
/// Topic 1.1: Getting Started with Flutter

// This file demonstrates the basic structure of a Flutter application
// and introduces key concepts like widgets and the main function.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library, providing UI widgets.

void main() { // The entry point of any Flutter application.
  runApp(const MyApp()); // Runs the specified widget (MyApp) as the root of the widget tree.
}

class MyApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable and doesn't change over time.
  const MyApp({super.key}); // Constructor for MyApp, taking an optional Key for widget identification.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the part of the user interface represented by this widget.
    return MaterialApp( // A widget that provides basic Material Design app functionality (e.g., navigation, themes).
      title: 'Flutter Demo', // The title of the application shown in the device's task switcher.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.blue, // Sets the primary color swatch for the app to blue.
      ),
      home: Scaffold( // Implements the basic Material Design visual layout structure.
        appBar: AppBar( // A Material Design app bar that displays a title and other common actions.
          title: const Text('Getting Started'), // The title text displayed in the app bar.
        ),
        body: const Center( // The primary content of the Scaffold, centered on the screen.
          child: Text( // A widget that displays a string of text.
            'Hello, Flutter!', // The actual text content to display.
            style: TextStyle(fontSize: 24), // Defines the style for the text, in this case, a font size of 24.
          ),
        ),
      ),
    );
  }
}
