/// Module 2: Flutter UI Basics
/// Topic 2.3: User Interaction and Gestures

// This file demonstrates handling user interaction and gestures in Flutter,
// including GestureDetector, TextField, and Form.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.

void main() { // The entry point of the Flutter application.
  runApp(const UserInteractionApp()); // Runs the root widget of the application.
}

class UserInteractionApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const UserInteractionApp({super.key}); // Constructor for UserInteractionApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality.
      title: 'User Interaction', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.indigo, // Sets the primary color swatch to indigo.
      ),
      home: const InteractionExamplesScreen(), // Sets the initial screen of the app.
    );
  }
}

class InteractionExamplesScreen extends StatefulWidget { // Defines a StatefulWidget.
  const InteractionExamplesScreen({super.key}); // Constructor for InteractionExamplesScreen.

  @override // Indicates that this method overrides a method from its superclass.
  State<InteractionExamplesScreen> createState() => _InteractionExamplesScreenState(); // Creates the mutable state for this widget.
}

class _InteractionExamplesScreenState extends State<InteractionExamplesScreen> { // The mutable state for InteractionExamplesScreen.
  String _gestureMessage = "Tap, Long Press, or Double Tap the container!"; // State variable for gesture messages.
  final TextEditingController _textEditingController = TextEditingController(); // Controller for the TextField.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // A key to uniquely identify the Form widget.
  String _submittedText = ""; // State variable to store submitted text from TextField.

  @override // Indicates that this method overrides a method from its superclass.
  void dispose() { // Called when this object and its `State` are removed from the tree permanently.
    _textEditingController.dispose(); // Disposes the TextEditingController to free up resources.
    super.dispose(); // Calls the superclass's dispose method.
  }

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this stateful widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('User Interaction & Gestures'), // The title of the app bar.
      ),
      body: SingleChildScrollView( // Allows the content to be scrollable if it exceeds the screen size.
        padding: const EdgeInsets.all(16.0), // Adds 16 pixels of padding on all sides.
        child: Column( // Arranges its children in a vertical array.
          crossAxisAlignment: CrossAxisAlignment.stretch, // Stretches children horizontally to fill the available width.
          children: <Widget>[ // The list of widgets to display in the column.
            // GestureDetector
            _buildSectionTitle('GestureDetector'), // Helper widget to display a section title.
            GestureDetector( // A widget that detects gestures.
              onTap: () { // Callback for a tap gesture.
                setState(() { // Notifies the framework that the internal state of this object has changed.
                  _gestureMessage = "Container Tapped!"; // Updates the message.
                });
              },
              onDoubleTap: () { // Callback for a double tap gesture.
                setState(() { // Notifies the framework that the internal state of this object has changed.
                  _gestureMessage = "Container Double Tapped!"; // Updates the message.
                });
              },
              onLongPress: () { // Callback for a long press gesture.
                setState(() { // Notifies the framework that the internal state of this object has changed.
                  _gestureMessage = "Container Long Pressed!"; // Updates the message.
                });
              },
              child: Container( // The child widget on which gestures are detected.
                height: 100, // Sets a fixed height for the container.
                color: Colors.blueAccent[100], // Sets a light blue background color.
                alignment: Alignment.center, // Centers the child within the container.
                child: Text( // Displays the gesture message.
                  _gestureMessage, // The message content.
                  style: const TextStyle(fontSize: 16), // Styles the text.
                  textAlign: TextAlign.center, // Centers the text horizontally.
                ),
              ),
            ),
            const SizedBox(height: 30), // Provides vertical spacing.

            // TextField
            _buildSectionTitle('TextField'), // Helper widget to display a section title.
            TextField( // A Material Design text input field.
              controller: _textEditingController, // Associates a controller to manage the text field's text.
              decoration: const InputDecoration( // Defines the visual properties of the text field.
                border: OutlineInputBorder(), // Adds an outline border to the text field.
                labelText: 'Enter some text', // A label that floats above the input field.
                hintText: 'Type here...', // Placeholder text displayed when the input is empty.
              ),
              onChanged: (text) { // Callback for when the text in the input field changes.
                // You can react to text changes here
                print("Text changed: $text"); // Prints the changed text to the console.
              },
              onSubmitted: (text) { // Callback for when the user submits the text (e.g., by pressing Enter).
                setState(() { // Notifies the framework that the internal state of this object has changed.
                  _submittedText = "Submitted: $text"; // Updates the submitted text.
                });
              },
            ),
            const SizedBox(height: 10), // Provides vertical spacing.
            Text(_submittedText.isEmpty ? "" : _submittedText), // Displays the submitted text, or an empty string if nothing is submitted.
            const SizedBox(height: 30), // Provides vertical spacing.

            // Form
            _buildSectionTitle('Form and TextFormField'), // Helper widget to display a section title.
            Form( // A widget that groups multiple form fields.
              key: _formKey, // Assigns a GlobalKey to the Form for validating it.
              child: Column( // Arranges form fields vertically.
                children: <Widget>[ // The children of the Column.
                  TextFormField( // A Material Design text input field that can be validated.
                    decoration: const InputDecoration( // Defines the visual properties of the text field.
                      labelText: 'Email', // A label for the email input.
                      border: OutlineInputBorder(), // Adds an outline border.
                    ),
                    validator: (value) { // A function that validates the input.
                      if (value == null || value.isEmpty) { // Checks if the input is empty.
                        return 'Please enter your email'; // Returns an error message if empty.
                      }
                      if (!value.contains('@')) { // Checks for a valid email format.
                        return 'Please enter a valid email'; // Returns an error if email is invalid.
                      }
                      return null; // Returns null if the input is valid.
                    },
                  ),
                  const SizedBox(height: 20), // Provides vertical spacing.
                  TextFormField( // Another TextFormField for password.
                    obscureText: true, // Hides the input text for sensitive information.
                    decoration: const InputDecoration( // Defines the visual properties.
                      labelText: 'Password', // A label for the password input.
                      border: OutlineInputBorder(), // Adds an outline border.
                    ),
                    validator: (value) { // A function that validates the password input.
                      if (value == null || value.isEmpty) { // Checks if the input is empty.
                        return 'Please enter your password'; // Returns an error message if empty.
                      }
                      if (value.length < 6) { // Checks if the password meets minimum length.
                        return 'Password must be at least 6 characters'; // Returns an error if too short.
                      }
                      return null; // Returns null if the input is valid.
                    },
                  ),
                  const SizedBox(height: 20), // Provides vertical spacing.
                  ElevatedButton( // A button to submit the form.
                    onPressed: () { // Callback for when the button is pressed.
                      if (_formKey.currentState!.validate()) { // Validates all TextFormFields within this Form.
                        ScaffoldMessenger.of(context).showSnackBar( // Shows a SnackBar.
                          const SnackBar(content: Text('Form submitted successfully!')), // Displays success message.
                        );
                      }
                    },
                    child: const Text('Submit Form'), // Text displayed on the button.
                  ),
                ],
              ),
            ),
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
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold), // Styles the title text.
      ),
    );
  }
}
