/// Module 6: Advanced Topics and Deployment
/// Topic 6.1: Platform Specific Code

// This file demonstrates how to use the Platform class to check the operating system
// and Method Channels for platform-specific functionality (though MethodChannel
// implementation would require native code and is outlined conceptually).

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.
import 'dart:io' show Platform; // Explicitly imports the `Platform` class from Dart's I/O library to check the operating system.
import 'package:flutter/services.dart'; // Imports Flutter's services library, which includes `MethodChannel`.

void main() { // The entry point of the Flutter application.
  runApp(const PlatformSpecificCodeApp()); // Runs the root widget of the application.
}

class PlatformSpecificCodeApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const PlatformSpecificCodeApp({super.key}); // Constructor for PlatformSpecificCodeApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality (e.g., navigation, themes).
      title: 'Platform Specific Code', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.deepOrange, // Sets the primary color swatch to deep orange.
      ),
      home: const PlatformScreen(), // Sets the initial screen of the app.
    );
  }
}

class PlatformScreen extends StatefulWidget { // Defines a StatefulWidget, which holds mutable state.
  const PlatformScreen({super.key}); // Constructor for PlatformScreen.

  @override // Indicates that this method overrides a method from its superclass.
  State<PlatformScreen> createState() => _PlatformScreenState(); // Creates the mutable state for this widget.
}

class _PlatformScreenState extends State<PlatformScreen> { // The mutable state for PlatformScreen.
  String _platformInfo = "Detecting platform..."; // State variable to hold platform information.
  String _batteryLevel = "Battery level: Unknown"; // State variable to hold battery level information.

  static const MethodChannel _platform = MethodChannel('com.example.flutter_syllabus/battery'); // Defines a MethodChannel to communicate with platform-specific code.

  @override // Indicates that this method overrides a method from its superclass.
  void initState() { // Called exactly once when the widget is inserted in the widget tree.
    super.initState(); // Calls the superclass's initState method.
    _getPlatformInfo(); // Calls a method to get and display platform information.
    _getBatteryLevel(); // Calls a method to get and display battery level (via MethodChannel).
  }

  void _getPlatformInfo() { // Method to determine and set the current platform information.
    setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
      if (Platform.isAndroid) { // Checks if the current platform is Android.
        _platformInfo = "Running on Android"; // Sets the platform info for Android.
      } else if (Platform.isIOS) { // Checks if the current platform is iOS.
        _platformInfo = "Running on iOS"; // Sets the platform info for iOS.
      } else if (Platform.isFuchsia) { // Checks if the current platform is Fuchsia.
        _platformInfo = "Running on Fuchsia"; // Sets the platform info for Fuchsia.
      } else if (Platform.isLinux) { // Checks if the current platform is Linux.
        _platformInfo = "Running on Linux"; // Sets the platform info for Linux.
      } else if (Platform.isMacOS) { // Checks if the current platform is macOS.
        _platformInfo = "Running on macOS"; // Sets the platform info for macOS.
      } else if (Platform.isWindows) { // Checks if the current platform is Windows.
        _platformInfo = "Running on Windows"; // Sets the platform info for Windows.
      } else { // Handles any other unknown platforms.
        _platformInfo = "Running on an unknown platform"; // Sets the platform info for unknown platforms.
      }
    });
  }

  Future<void> _getBatteryLevel() async { // Asynchronous method to get battery level using MethodChannel.
    String batteryLevel; // Declares a local variable to store the battery level message.
    try { // Starts a try-catch block to handle potential errors from platform calls.
      // This call will only work if the native code is implemented
      // (e.g., in Kotlin/Java for Android or Swift/Objective-C for iOS)
      final int result = await _platform.invokeMethod('getBatteryLevel'); // Invokes a platform method named 'getBatteryLevel' and awaits its integer result.
      batteryLevel = 'Battery level: $result%'; // Formats the battery level into a display string.
    } on PlatformException catch (e) { // Catches specific PlatformException errors.
      batteryLevel = "Failed to get battery level: '${e.message}'.\n(Native code not implemented for this example)"; // Sets an error message if the platform method fails.
    }

    setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
      _batteryLevel = batteryLevel; // Updates the state variable with the battery level message.
    });
  }

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this stateful widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Platform Specific Code'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Padding( // Adds padding around its child.
          padding: const EdgeInsets.all(16.0), // Adds 16 pixels of padding on all sides.
          child: Column( // Arranges its children in a vertical array.
            mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
            children: <Widget>[ // The list of widgets to display in the column.
              Text( // Displays a string of text.
                _platformInfo, // Displays the detected platform information.
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold), // Styles the text with font size and bold weight.
                textAlign: TextAlign.center, // Centers the text horizontally.
              ),
              const SizedBox(height: 20), // Provides vertical spacing.
              const Text( // Displays a string of text.
                'MethodChannel Example (Conceptual):', // Introductory text for the MethodChannel example.
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold), // Styles the text.
                textAlign: TextAlign.center, // Centers the text horizontally.
              ),
              const SizedBox(height: 10), // Provides vertical spacing.
              Text( // Displays the battery level information.
                _batteryLevel, // The battery level message.
                textAlign: TextAlign.center, // Centers the text horizontally.
                style: const TextStyle(fontSize: 16), // Styles the text with a font size of 16.
              ),
              const SizedBox(height: 20), // Provides vertical spacing.
              ElevatedButton( // A Material Design button.
                onPressed: _getBatteryLevel, // Calls the `_getBatteryLevel` method when the button is pressed.
                child: const Text('Get Battery Level (via MethodChannel)'), // Text displayed on the button.
              ),
              const SizedBox(height: 20), // Provides vertical spacing.
              const Text( // Displays a note about MethodChannel implementation.
                'Note: The MethodChannel example requires native platform code ' // First part of the explanatory note.
                'implementation (e.g., Android Kotlin/Java, iOS Swift/Objective-C) ' // Second part of the explanatory note.
                'to function correctly. This file only shows the Flutter-side usage.', // Third part of the explanatory note.
                style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey), // Styles the note with a smaller font, italic style, and grey color.
                textAlign: TextAlign.center, // Centers the text horizontally.
              ),
            ],
          ),
        ),
      ),
    );
  }
}
