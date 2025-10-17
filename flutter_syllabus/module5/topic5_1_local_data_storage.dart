/// Module 5: Data and Networking
/// Topic 5.1: Local Data Storage

// This file demonstrates local data storage using shared_preferences and basic file operations.
// For `sqflite`, you would need to add `sqflite` and `path` dependencies to your `pubspec.yaml`
// and implement more complex database operations.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.
import 'package:shared_preferences/shared_preferences.dart'; // Imports the shared_preferences package for simple key-value storage.
import 'dart:io'; // Imports Dart's I/O library for file operations.
import 'package:path_provider/path_provider.dart'; // Imports path_provider to get platform-specific file system locations.

void main() { // The entry point of the Flutter application.
  runApp(const LocalDataStorageApp()); // Runs the root widget of the application.
}

class LocalDataStorageApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const LocalDataStorageApp({super.key}); // Constructor for LocalDataStorageApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality (e.g., navigation, themes).
      title: 'Local Data Storage', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.lightGreen, // Sets the primary color swatch to light green.
      ),
      home: const LocalDataScreen(), // Sets the initial screen of the app.
    );
  }
}

class LocalDataScreen extends StatefulWidget { // Defines a StatefulWidget, which holds mutable state.
  const LocalDataScreen({super.key}); // Constructor for LocalDataScreen.

  @override // Indicates that this method overrides a method from its superclass.
  State<LocalDataScreen> createState() => _LocalDataScreenState(); // Creates the mutable state for this widget.
}

class _LocalDataScreenState extends State<LocalDataScreen> { // The mutable state for LocalDataScreen.
  String _savedText = "No data saved (SharedPreferences)"; // State variable for SharedPreferences data.
  String _fileContent = "No data saved (File)"; // State variable for file content.
  final TextEditingController _prefController = TextEditingController(); // Controller for the SharedPreferences TextField.
  final TextEditingController _fileController = TextEditingController(); // Controller for the File Operations TextField.

  @override // Indicates that this method overrides a method from its superclass.
  void initState() { // Called exactly once when the widget is inserted in the widget tree.
    super.initState(); // Calls the superclass's initState method.
    _loadSharedPreferences(); // Loads data from SharedPreferences when the widget initializes.
    _readFile(); // Reads content from the local file when the widget initializes.
  }

  @override // Indicates that this method overrides a method from its superclass.
  void dispose() { // Called when this object and its `State` are removed from the tree permanently.
    _prefController.dispose(); // Disposes the SharedPreferences TextEditingController to free up resources.
    _fileController.dispose(); // Disposes the File Operations TextEditingController.
    super.dispose(); // Calls the superclass's dispose method.
  }

  // --- SharedPreferences --- //
  Future<void> _saveSharedPreferences(String value) async { // Asynchronous method to save data to SharedPreferences.
    final prefs = await SharedPreferences.getInstance(); // Gets an instance of SharedPreferences.
    await prefs.setString('my_text_key', value); // Saves a string value to SharedPreferences with a given key.
    _loadSharedPreferences(); // Reloads the saved data to update the UI.
  }

  Future<void> _loadSharedPreferences() async { // Asynchronous method to load data from SharedPreferences.
    final prefs = await SharedPreferences.getInstance(); // Gets an instance of SharedPreferences.
    setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
      _savedText = prefs.getString('my_text_key') ?? "No data saved (SharedPreferences)"; // Retrieves the string value, or a default message if not found.
    });
  }

  // --- File Operations --- //
  Future<String> get _localPath async { // A getter to asynchronously get the local path for application documents.
    final directory = await getApplicationDocumentsDirectory(); // Gets the directory where the app can store files.
    return directory.path; // Returns the path as a string.
  }

  Future<File> get _localFile async { // A getter to asynchronously get the local file object.
    final path = await _localPath; // Awaits the local path.
    return File('$path/my_file.txt'); // Returns a File object pointing to 'my_file.txt' in the app's document directory.
  }

  Future<File> _writeFile(String content) async { // Asynchronous method to write content to the local file.
    final file = await _localFile; // Awaits the local file object.
    return file.writeAsString(content); // Writes the given string content to the file.
  }

  Future<void> _readFile() async { // Asynchronous method to read content from the local file.
    try { // Attempts to read the file.
      final file = await _localFile; // Awaits the local file object.
      String contents = await file.readAsString(); // Reads the entire contents of the file as a string.
      setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
        _fileContent = contents; // Updates the state variable with the file content.
      });
    } catch (e) { // Catches any exceptions that occur during file reading.
      setState(() { // Notifies the Flutter framework that the internal state of this object has changed.
        _fileContent = "No data saved (File) or Error: $e"; // Updates the state variable with an error message.
      });
    }
  }

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this stateful widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Local Data Storage'), // The title of the app bar.
      ),
      body: SingleChildScrollView( // Allows the content to be scrollable if it exceeds the screen size.
        padding: const EdgeInsets.all(16.0), // Adds 16 pixels of padding on all sides.
        child: Column( // Arranges its children in a vertical array.
          crossAxisAlignment: CrossAxisAlignment.stretch, // Stretches children horizontally to fill the available width.
          children: <Widget>[ // The list of widgets to display in the column.
            // SharedPreferences Section
            _buildSectionTitle('SharedPreferences'), // Helper widget to display a section title.
            TextField( // A Material Design text input field.
              controller: _prefController, // Associates a controller to manage the text field's text.
              decoration: const InputDecoration( // Defines the visual properties of the text field.
                border: OutlineInputBorder(), // Adds an outline border to the text field.
                labelText: 'Enter text for SharedPreferences', // A label that floats above the input field.
              ),
            ),
            const SizedBox(height: 10), // Provides vertical spacing.
            ElevatedButton( // A button to save data to SharedPreferences.
              onPressed: () => _saveSharedPreferences(_prefController.text), // Calls `_saveSharedPreferences` with the current text field value when pressed.
              child: const Text('Save to SharedPreferences'), // Text displayed on the button.
            ),
            const SizedBox(height: 10), // Provides vertical spacing.
            Text('Saved: $_savedText'), // Displays the currently saved SharedPreferences text.
            const SizedBox(height: 30), // Provides vertical spacing.

            // File Operations Section
            _buildSectionTitle('File Operations'), // Helper widget to display a section title.
            TextField( // A Material Design text input field for file operations.
              controller: _fileController, // Associates a controller to manage the text field's text.
              decoration: const InputDecoration( // Defines the visual properties of the text field.
                border: OutlineInputBorder(), // Adds an outline border to the text field.
                labelText: 'Enter text for File Storage', // A label that floats above the input field.
              ),
            ),
            const SizedBox(height: 10), // Provides vertical spacing.
            ElevatedButton( // A button to save data to a local file.
              onPressed: () async { // Asynchronous callback function executed when the button is pressed.
                await _writeFile(_fileController.text); // Awaits the completion of writing the text to the file.
                _readFile(); // Reloads the file content to update the UI.
              },
              child: const Text('Save to File'), // Text displayed on the button.
            ),
            const SizedBox(height: 10), // Provides vertical spacing.
            Text('File Content: $_fileContent'), // Displays the currently read file content.
            const SizedBox(height: 30), // Provides vertical spacing.
          ],
        ),
      ),
    );
  }

  // Helper widget to build a section title.
  Widget _buildSectionTitle(String title) { // Defines a helper method to create a section title widget.
    return Padding( // Adds padding around the text.
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 0), // Adds vertical padding.
      child: Text( // Displays the title text.
        title, // The title string.
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.lightGreen[800]), // Styles the title text.
      ),
    );
  }
}
