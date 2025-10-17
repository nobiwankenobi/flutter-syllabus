/// Module 3: Advanced UI and Navigation
/// Topic 3.2: Navigation and Routing

// This file demonstrates basic navigation, named routes, and passing data between screens.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.

void main() { // The entry point of the Flutter application.
  runApp(const NavigationApp()); // Runs the root widget of the application.
}

class NavigationApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const NavigationApp({super.key}); // Constructor for NavigationApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality (e.g., navigation, themes).
      title: 'Navigation and Routing', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.deepOrange, // Sets the primary color swatch to deep orange.
      ),
      // Define named routes
      routes: { // A map of named routes used for navigating to different screens.
        '/first': (context) => const FirstScreen(), // Defines the route for 'first' screen.
        '/second': (context) => const SecondScreen(), // Defines the route for 'second' screen.
        '/third': (context) => const ThirdScreen(), // Defines the route for 'third' screen.
      },
      home: const HomeScreen(), // Sets the initial screen of the app.
    );
  }
}

class HomeScreen extends StatelessWidget { // Defines the home screen of the application.
  const HomeScreen({super.key}); // Constructor for HomeScreen.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Home Screen'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Column( // Arranges its children in a vertical array.
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
          children: <Widget>[ // The list of widgets to display in the column.
            ElevatedButton( // A Material Design button with a filled background.
              onPressed: () { // Callback function executed when the button is pressed.
                // Basic navigation: navigate to a new screen
                Navigator.push( // Pushes a new route onto the navigator.
                  context, // The build context of the widget.
                  MaterialPageRoute(builder: (context) => const FirstScreen()), // Creates a route for the FirstScreen.
                );
              },
              child: const Text('Go to First Screen (Basic)'), // Text displayed on the button.
            ),
            const SizedBox(height: 20), // Provides vertical spacing.
            ElevatedButton( // Another button for navigation.
              onPressed: () { // Callback function executed when the button is pressed.
                // Named route navigation
                Navigator.pushNamed(context, '/first'); // Navigates to a named route.
              },
              child: const Text('Go to First Screen (Named)'), // Text displayed on the button.
            ),
            const SizedBox(height: 20), // Provides vertical spacing.
            ElevatedButton( // Another button for navigation with data.
              onPressed: () { // Callback function executed when the button is pressed.
                // Navigate with arguments to the second screen
                Navigator.pushNamed( // Navigates to a named route, passing arguments.
                  context, // The build context of the widget.
                  '/second', // The name of the route.
                  arguments: 'Hello from Home Screen!', // Data passed as arguments.
                );
              },
              child: const Text('Go to Second Screen (with Data)'), // Text displayed on the button.
            ),
            const SizedBox(height: 20), // Provides vertical spacing.
            ElevatedButton( // Button to navigate and expect a result back.
              onPressed: () { // Callback function executed when the button is pressed.
                // Navigate to third screen and expect a result back
                _navigateAndDisplaySelection(context); // Calls a method to navigate and handle result.
              },
              child: const Text('Go to Third Screen (for Result)'), // Text displayed on the button.
            ),
          ],
        ),
      ),
    );
  }

  // A method that launches the ThirdScreen and awaits the result from Navigator.pop
  Future<void> _navigateAndDisplaySelection(BuildContext context) async { // Defines an asynchronous method for navigation and result handling.
    final result = await Navigator.push( // Pushes a new route and awaits its result.
      context, // The build context of the widget.
      MaterialPageRoute(builder: (context) => const ThirdScreen()), // Creates a route for the ThirdScreen.
    );

    if (!context.mounted) return; // Checks if the widget is still mounted in the widget tree.

    ScaffoldMessenger.of(context) // Provides API for showing snack bars and other material messages.
      ..removeCurrentSnackBar() // Removes any currently displayed snack bar.
      ..showSnackBar(SnackBar(content: Text('$result'))); // Shows a new snack bar with the result.
  }
}

class FirstScreen extends StatelessWidget { // Defines the first screen of the application.
  const FirstScreen({super.key}); // Constructor for FirstScreen.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('First Screen'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Column( // Arranges its children in a vertical array.
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
          children: <Widget>[ // The list of widgets to display in the column.
            const Text('This is the First Screen!'), // Displays a text message.
            const SizedBox(height: 20), // Provides vertical spacing.
            ElevatedButton( // A button to go back.
              onPressed: () { // Callback function executed when the button is pressed.
                Navigator.pop(context); // Pops the current route off the navigator stack, returning to the previous screen.
              },
              child: const Text('Go Back'), // Text displayed on the button.
            ),
          ],
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget { // Defines the second screen of the application.
  const SecondScreen({super.key}); // Constructor for SecondScreen.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    // Extract the arguments from the current ModalRoute
    // settings and cast them as a String.
    final String? message = ModalRoute.of(context)!.settings.arguments as String?; // Extracts arguments passed during navigation.

    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Second Screen'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Column( // Arranges its children in a vertical array.
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
          children: <Widget>[ // The list of widgets to display in the column.
            Text('Message from previous screen: ${message ?? "No message"}'), // Displays the message received from the previous screen.
            const SizedBox(height: 20), // Provides vertical spacing.
            ElevatedButton( // A button to go back.
              onPressed: () { // Callback function executed when the button is pressed.
                Navigator.pop(context); // Pops the current route off the navigator stack.
              },
              child: const Text('Go Back'), // Text displayed on the button.
            ),
          ],
        ),
      ),
    );
  }
}

class ThirdScreen extends StatelessWidget { // Defines the third screen of the application.
  const ThirdScreen({super.key}); // Constructor for ThirdScreen.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Third Screen'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Column( // Arranges its children in a vertical array.
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
          children: <Widget>[ // The list of widgets to display in the column.
            const Text('Choose an option to go back:'), // Displays a prompt.
            const SizedBox(height: 20), // Provides vertical spacing.
            ElevatedButton( // Button for selecting Option A.
              onPressed: () { // Callback function executed when the button is pressed.
                // Pop with a result
                Navigator.pop(context, 'Option A selected!'); // Pops the current route, returning a result.
              },
              child: const Text('Select Option A'), // Text displayed on the button.
            ),
            const SizedBox(height: 10), // Provides vertical spacing.
            ElevatedButton( // Button for selecting Option B.
              onPressed: () { // Callback function executed when the button is pressed.
                // Pop with a result
                Navigator.pop(context, 'Option B selected!'); // Pops the current route, returning a result.
              },
              child: const Text('Select Option B'), // Text displayed on the button.
            ),
          ],
        ),
      ),
    );
  }
}
