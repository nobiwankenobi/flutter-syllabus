/// Module 5: Data and Networking
/// Topic 5.2: Working with APIs

// This file demonstrates how to perform HTTP GET requests and parse JSON data.
// Requires the `http` package. Add `http: ^0.13.0` (or latest) to your pubspec.yaml.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.
import 'package:http/http.dart' as http; // Imports the http package for making network requests.
import 'dart:convert'; // Imports the dart:convert library for JSON encoding and decoding.

void main() { // The entry point of the Flutter application.
  runApp(const ApiIntegrationApp()); // Runs the root widget of the application.
}

class ApiIntegrationApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const ApiIntegrationApp({super.key}); // Constructor for ApiIntegrationApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality (e.g., navigation, themes).
      title: 'API Integration', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.deepPurple, // Sets the primary color swatch to deep purple.
      ),
      home: const ApiCallScreen(), // Sets the initial screen of the app.
    );
  }
}

class ApiCallScreen extends StatefulWidget { // Defines a StatefulWidget, which holds mutable state.
  const ApiCallScreen({super.key}); // Constructor for ApiCallScreen.

  @override // Indicates that this method overrides a method from its superclass.
  State<ApiCallScreen> createState() => _ApiCallScreenState(); // Creates the mutable state for this widget.
}

class _ApiCallScreenState extends State<ApiCallScreen> { // The mutable state for ApiCallScreen.
  String _data = "Press button to fetch data"; // State variable to hold fetched data or messages.
  bool _isLoading = false; // State variable to indicate if data is currently being fetched.

  Future<void> _fetchData() async { // Asynchronous method to fetch data from an API.
    setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
      _isLoading = true; // Sets loading state to true.
      _data = "Fetching data..."; // Updates the data message to indicate fetching.
    });

    try { // Starts a try-catch block to handle potential errors during the network request.
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts/1')); // Makes an HTTP GET request to the specified URL.

      if (response.statusCode == 200) { // Checks if the HTTP response status code is 200 (OK).
        // If the server returns a 200 OK response, parse the JSON.
        Map<String, dynamic> jsonResponse = jsonDecode(response.body); // Decodes the JSON string from the response body into a Map.
        setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
          _data = "Title: ${jsonResponse['title']}\nBody: ${jsonResponse['body']}"; // Extracts 'title' and 'body' from the JSON and updates the data message.
        });
      } else { // If the server did not return a 200 OK response.
        // If the server did not return a 200 OK response, throw an exception.
        setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
          _data = "Failed to load data: ${response.statusCode}"; // Updates the data message with an error including the status code.
        });
      }
    } catch (e) { // Catches any exceptions that occur during the try block.
      setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
        _data = "Error: $e"; // Updates the data message with the error information.
      });
    } finally { // Ensures this block runs regardless of whether an exception occurred or not.
      setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
        _isLoading = false; // Sets loading state back to false.
      });
    }
  }

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this stateful widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Working with APIs'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Padding( // Adds padding around its child.
          padding: const EdgeInsets.all(16.0), // Adds 16 pixels of padding on all sides.
          child: Column( // Arranges its children in a vertical array.
            mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
            children: <Widget>[ // The list of widgets to display in the column.
              Text( // Displays a string of text.
                _data, // Displays the current data message.
                textAlign: TextAlign.center, // Centers the text horizontally.
                style: const TextStyle(fontSize: 16), // Styles the text with a font size of 16.
              ),
              const SizedBox(height: 30), // Provides vertical spacing.
              _isLoading // Conditionally displays a CircularProgressIndicator or an ElevatedButton.
                  ? const CircularProgressIndicator() // Shows a loading indicator if `_isLoading` is true.
                  : ElevatedButton( // A Material Design button.
                      onPressed: _fetchData, // Calls the `_fetchData` method when the button is pressed.
                      child: const Text('Fetch Data from API'), // Text displayed on the button.
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
