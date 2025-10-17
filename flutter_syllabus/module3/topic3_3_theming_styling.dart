/// Module 3: Advanced UI and Navigation
/// Topic 3.3: Theming and Styling

// This file demonstrates how to implement theming and styling in Flutter,
// including ThemeData, custom fonts, and assets.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.

void main() { // The entry point of the Flutter application.
  runApp(const ThemingAndStylingApp()); // Runs the root widget of the application.
}

class ThemingAndStylingApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const ThemingAndStylingApp({super.key}); // Constructor for ThemingAndStylingApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality (e.g., navigation, themes).
      title: 'Theming and Styling', // The title of the application.
      // Define the app's theme
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.blueGrey, // Sets the primary color swatch for the app to blue grey.
        // Define custom text theme
        textTheme: const TextTheme( // Defines a custom text theme for various text styles.
          displayLarge: TextStyle(fontSize: 72.0, fontWeight: FontWeight.bold), // Styles for large display text.
          titleLarge: TextStyle(fontSize: 36.0, fontStyle: FontStyle.italic), // Styles for large title text.
          bodyMedium: TextStyle(fontSize: 14.0, fontFamily: 'Hind'), // Styles for medium body text, with a custom font family.
        ),
        appBarTheme: const AppBarTheme( // Defines the theme for the AppBar.
          backgroundColor: Colors.blueGrey, // Sets the background color of the app bar.
          foregroundColor: Colors.white, // Sets the color for text and icons on the app bar.
        ),
        // Define button theme
        elevatedButtonTheme: ElevatedButtonThemeData( // Defines the theme for ElevatedButton widgets.
          style: ElevatedButton.styleFrom( // Defines the default style for ElevatedButtons.
            backgroundColor: Colors.blueGrey[700], // Sets the button's background color.
            foregroundColor: Colors.white, // Sets the button's text color.
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15), // Sets horizontal and vertical padding.
            textStyle: const TextStyle(fontSize: 16), // Sets the text style for the button's label.
          ),
        ),
      ),
      home: const ThemingScreen(), // Sets the initial screen of the app.
    );
  }
}

class ThemingScreen extends StatelessWidget { // Defines a StatelessWidget for demonstrating theming.
  const ThemingScreen({super.key}); // Constructor for ThemingScreen.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Theming and Styling'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Padding( // Adds padding around its child.
          padding: const EdgeInsets.all(16.0), // Adds 16 pixels of padding on all sides.
          child: Column( // Arranges its children in a vertical array.
            mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
            children: <Widget>[ // The list of widgets to display in the column.
              Text( // Displays a string of text.
                'This is Display Large', // The text content.
                style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 24, color: Theme.of(context).primaryColor), // Applies and adjusts the displayLarge text style from the theme.
              ),
              const SizedBox(height: 20), // Provides vertical spacing.
              Text( // Displays a string of text.
                'This is Title Large', // The text content.
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 20), // Applies and adjusts the titleLarge text style from the theme.
              ),
              const SizedBox(height: 20), // Provides vertical spacing.
              Text( // Displays a string of text.
                'This is Body Medium with custom font.', // The text content.
                style: Theme.of(context).textTheme.bodyMedium, // Applies the bodyMedium text style from the theme.
              ),
              const SizedBox(height: 30), // Provides vertical spacing.
              ElevatedButton( // A Material Design button.
                onPressed: () { // Callback function executed when the button is pressed.
                  ScaffoldMessenger.of(context).showSnackBar( // Shows a SnackBar at the bottom of the screen.
                    const SnackBar(content: Text('Button Pressed with Theme Styles')), // The content of the SnackBar.
                  );
                },
                child: const Text('Themed Button'), // Text displayed on the button.
              ),
              const SizedBox(height: 30), // Provides vertical spacing.
              // Demonstrating asset usage (e.g., an image)
              // To use an asset image, first declare it in pubspec.yaml:
              // flutter:
              //   assets:
              //     - assets/images/flutter_logo.png
              // Then create the assets/images/ directory and place your image there.
              // Image.asset('assets/images/flutter_logo.png', width: 150, height: 150), // Example of loading an image from assets.
              // For demonstration purposes, we'll use a network image.
              Image.network( // Displays an image from a network URL.
                'https://flutter.dev/assets/images/homepage/routing-desktop.png', // The URL of the image.
                width: 150, // Sets the width of the image.
                height: 150, // Sets the height of the image.
              ),
              const SizedBox(height: 10), // Provides vertical spacing.
              const Text( // Displays a string of text.
                '(Image is from network for demonstration)', // The text content.
                style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey), // Styles the text with a smaller font, italic style, and grey color.
              ),
            ],
          ),
        ),
      ),
    );
  }
}
