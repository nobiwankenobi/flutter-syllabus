/// Module 4: State Management
/// Topic 4.1: Introduction to State Management

// This file demonstrates basic state management using setState and the concept of "lifting state up".

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.

void main() { // The entry point of the Flutter application.
  runApp(const StateManagementIntroApp()); // Runs the root widget of the application.
}

class StateManagementIntroApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const StateManagementIntroApp({super.key}); // Constructor for StateManagementIntroApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality (e.g., navigation, themes).
      title: 'State Management Intro', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.blueAccent, // Sets the primary color swatch for the app to blue accent.
      ),
      home: const CounterParentScreen(), // Sets the initial screen of the app.
    );
  }
}

// Parent Widget: Lifts the state up
class CounterParentScreen extends StatefulWidget { // Defines a StatefulWidget for the parent, which holds and manages state.
  const CounterParentScreen({super.key}); // Constructor for CounterParentScreen.

  @override // Indicates that this method overrides a method from its superclass.
  State<CounterParentScreen> createState() => _CounterParentScreenState(); // Creates the mutable state for this widget.
}

class _CounterParentScreenState extends State<CounterParentScreen> { // The mutable state for CounterParentScreen.
  int _counter = 0; // A private state variable to hold the counter value.

  void _incrementCounter() { // A method to increment the counter.
    setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
      _counter++; // Increments the counter value.
    });
  }

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this stateful widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('State Management Intro (setState)'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Column( // Arranges its children in a vertical array.
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
          children: <Widget>[ // The list of widgets to display in the column.
            const Text( // Displays a string of text.
              'You have pushed the button this many times:', // The text content.
            ),
            Text( // Displays the current counter value.
              '$_counter', // Displays the value of the `_counter` state variable.
              style: Theme.of(context).textTheme.headlineMedium, // Applies a headline medium text style from the theme.
            ),
            const SizedBox(height: 30), // Provides vertical spacing.
            // Child widget that receives the callback to update parent state
            CounterButton(onPressed: _incrementCounter), // Passes the `_incrementCounter` method as a callback to the child widget.
          ],
        ),
      ),
    );
  }
}

// Child Widget: Stateless, receives a callback from its parent to update state.
class CounterButton extends StatelessWidget { // Defines a Stateless widget for a button.
  final VoidCallback onPressed; // A callback function to be executed when the button is pressed.

  const CounterButton({super.key, required this.onPressed}); // Constructor for CounterButton, requiring the `onPressed` callback.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return ElevatedButton( // A Material Design button with a filled background.
      onPressed: onPressed, // Calls the `onPressed` callback when the button is pressed.
      child: const Text('Increment Counter'), // Text displayed on the button.
    );
  }
}

// Another example using a StatefulWidget directly
class SimpleCounterScreen extends StatefulWidget { // Defines another StatefulWidget for a simple counter.
  const SimpleCounterScreen({super.key}); // Constructor for SimpleCounterScreen.

  @override // Indicates that this method overrides a method from its superclass.
  State<SimpleCounterScreen> createState() => _SimpleCounterScreenState(); // Creates the mutable state for this widget.
}

class _SimpleCounterScreenState extends State<SimpleCounterScreen> { // The mutable state for SimpleCounterScreen.
  int _localCounter = 0; // A private state variable for the local counter.

  void _incrementLocalCounter() { // A method to increment the local counter.
    setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
      _localCounter++; // Increments the local counter value.
    });
  }

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this stateful widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Simple Counter (setState)'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Column( // Arranges its children in a vertical array.
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
          children: <Widget>[ // The list of widgets to display in the column.
            const Text( // Displays a string of text.
              'Local Counter Value:', // The text content.
            ),
            Text( // Displays the current local counter value.
              '$_localCounter', // Displays the value of the `_localCounter` state variable.
              style: Theme.of(context).textTheme.headlineMedium, // Applies a headline medium text style from the theme.
            ),
            ElevatedButton( // A button to increment the local counter.
              onPressed: _incrementLocalCounter, // Calls the `_incrementLocalCounter` method when the button is pressed.
              child: const Text('Increment Local Counter'), // Text displayed on the button.
            ),
          ],
        ),
      ),
    );
  }
}
