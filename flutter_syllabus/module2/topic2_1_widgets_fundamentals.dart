/// Module 2: Flutter UI Basics
/// Topic 2.1: Widgets Fundamentals

// This file introduces fundamental Flutter widgets, Stateless and Stateful Widgets,
// MaterialApp, Scaffold, Text, Image, Icon, and Button.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.

void main() { // The entry point of the Flutter application.
  runApp(const WidgetsFundamentalsApp()); // Runs the root widget of the application.
}

// StatelessWidget: Used for UI that does not depend on any mutable state.
class WidgetsFundamentalsApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const WidgetsFundamentalsApp({super.key}); // Constructor for WidgetsFundamentalsApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality.
      title: 'Widgets Fundamentals', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.deepPurple, // Sets the primary color swatch to deep purple.
      ),
      home: const BasicWidgetsScreen(), // Sets the initial screen of the app.
    );
  }
}

// StatefulWidget: Used for UI that can change dynamically based on user interaction or other factors.
class BasicWidgetsScreen extends StatefulWidget { // Defines a StatefulWidget.
  const BasicWidgetsScreen({super.key}); // Constructor for BasicWidgetsScreen.

  @override // Indicates that this method overrides a method from its superclass.
  State<BasicWidgetsScreen> createState() => _BasicWidgetsScreenState(); // Creates the mutable state for this widget.
}

class _BasicWidgetsScreenState extends State<BasicWidgetsScreen> { // The mutable state for BasicWidgetsScreen.
  String _buttonText = "Click Me!"; // A state variable to hold the button's text.

  void _changeButtonText() { // A method to change the button's text.
    setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
      _buttonText = "Clicked!"; // Updates the button's text.
    });
  }

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this stateful widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Widget Fundamentals'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Column( // Arranges its children in a vertical array.
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
          children: <Widget>[ // The list of widgets to display in the column.
            // Text Widget
            const Text( // Displays a string of text.
              'Hello from a Text Widget!', // The text content.
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold), // Styles the text with a font size and bold weight.
            ),
            const SizedBox(height: 20), // Provides a fixed-size empty space.
            // Image Widget (from assets or network)
            // For asset image, you need to add an asset path in pubspec.yaml
            // For example: assets:
            //                - images/
            // Image.asset('images/flutter_logo.png', width: 100, height: 100), // Example of loading an image from assets.
            Image.network( // Displays an image from a network URL.
              'https://flutter.dev/assets/images/flutter-logo-sharing.png', // The URL of the image.
              width: 100, // Sets the width of the image.
              height: 100, // Sets the height of the image.
            ),
            const SizedBox(height: 20), // Provides vertical spacing.
            // Icon Widget
            const Icon( // Displays a graphical icon.
              Icons.star, // Uses a star icon from Material Design icons.
              color: Colors.amber, // Sets the color of the icon to amber.
              size: 50, // Sets the size of the icon.
            ),
            const SizedBox(height: 20), // Provides vertical spacing.
            // Button Widget (ElevatedButton)
            ElevatedButton( // A Material Design button with a filled background.
              onPressed: _changeButtonText, // The callback function executed when the button is pressed.
              child: Text(_buttonText), // The text displayed on the button, which is a state variable.
            ),
            const SizedBox(height: 20), // Provides vertical spacing.
            // IconButton
            IconButton( // A material design icon button.
              icon: const Icon(Icons.favorite, color: Colors.red), // The icon to display, colored red.
              iconSize: 50, // The size of the icon.
              onPressed: () { // The callback function executed when the icon button is pressed.
                ScaffoldMessenger.of(context).showSnackBar( // Shows a SnackBar at the bottom of the screen.
                  const SnackBar(content: Text('Favorite pressed!')), // The content of the SnackBar.
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
