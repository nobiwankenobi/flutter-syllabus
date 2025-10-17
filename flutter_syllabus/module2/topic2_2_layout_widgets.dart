/// Module 2: Flutter UI Basics
/// Topic 2.2: Layout Widgets

// This file demonstrates various layout widgets in Flutter: Row, Column, Container,
// Padding, Center, Align, Stack, Expanded, and Flexible.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.

void main() { // The entry point of the Flutter application.
  runApp(const LayoutWidgetsApp()); // Runs the root widget of the application.
}

class LayoutWidgetsApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const LayoutWidgetsApp({super.key}); // Constructor for LayoutWidgetsApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality.
      title: 'Layout Widgets', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.green, // Sets the primary color swatch to green.
      ),
      home: const LayoutExamplesScreen(), // Sets the initial screen of the app.
    );
  }
}

class LayoutExamplesScreen extends StatelessWidget { // Defines a StatelessWidget for displaying layout examples.
  const LayoutExamplesScreen({super.key}); // Constructor for LayoutExamplesScreen.

  final List<String> _items = const [ // A list of strings used as data for lists and grids.
    'Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5',
    'Item 6', 'Item 7', 'Item 8', 'Item 9', 'Item 10',
  ];

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Layout Widgets'), // The title of the app bar.
      ),
      body: SingleChildScrollView( // Allows the content to be scrollable if it exceeds the screen size.
        child: Column( // Arranges its children in a vertical array.
          crossAxisAlignment: CrossAxisAlignment.stretch, // Stretches children horizontally to fill the available width.
          children: <Widget>[ // The list of widgets to display in the column.
            // Row and Column
            _buildSectionTitle('Row and Column'), // Helper widget to display a section title.
            Container( // A convenience widget that combines common painting, positioning, and sizing widgets.
              color: Colors.blue[100], // Sets a light blue background color for the container.
              padding: const EdgeInsets.all(10), // Adds 10 pixels of padding on all sides inside the container.
              child: Column( // A nested Column to arrange elements vertically.
                children: [ // The children of this inner Column.
                  Row( // Arranges its children in a horizontal array.
                    mainAxisAlignment: MainAxisAlignment.spaceAround, // Distributes free space evenly between the children and around them.
                    children: const <Widget>[ // The children of the Row.
                      Icon(Icons.star, size: 30, color: Colors.amber), // Displays a star icon.
                      Text('Row Item 1'), // Displays text.
                      Text('Row Item 2'), // Displays text.
                    ],
                  ),
                  const SizedBox(height: 10), // Provides vertical spacing.
                  Column( // Another nested Column.
                    children: const <Widget>[ // The children of this inner Column.
                      Text('Column Item A'), // Displays text.
                      Text('Column Item B'), // Displays text.
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20), // Provides vertical spacing.

            // Container and Padding
            _buildSectionTitle('Container and Padding'), // Helper widget to display a section title.
            Container( // An outer container.
              color: Colors.red[100], // Sets a light red background color.
              margin: const EdgeInsets.all(10), // Adds 10 pixels of empty space around the container.
              child: Padding( // A widget that insets its child by the given padding.
                padding: const EdgeInsets.all(20), // Adds 20 pixels of padding on all sides.
                child: Container( // An inner container within the padding.
                  color: Colors.red[300], // Sets a medium red background color.
                  child: const Text( // Displays text inside the inner container.
                    'Content inside Container with Padding', // The text content.
                    style: TextStyle(color: Colors.white), // Styles the text with white color.
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20), // Provides vertical spacing.

            // Center and Align
            _buildSectionTitle('Center and Align'), // Helper widget to display a section title.
            Container( // A container for demonstrating Center and Align.
              height: 150, // Sets a fixed height for the container.
              color: Colors.purple[100], // Sets a light purple background color.
              child: Stack( // Positions its children relative to its edges.
                children: const <Widget>[ // The children of the Stack.
                  Center( // Centers its child within itself.
                    child: Text('Centered Text'), // Displays centered text.
                  ),
                  Align( // Aligns its child within itself according to an AlignmentGeometry.
                    alignment: Alignment.bottomRight, // Aligns the child to the bottom right of the Stack.
                    child: Text('Aligned Bottom Right'), // Displays text aligned to the bottom right.
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20), // Provides vertical spacing.

            // Stack
            _buildSectionTitle('Stack'), // Helper widget to display a section title.
            Container( // A container for demonstrating Stack.
              height: 150, // Sets a fixed height.
              width: double.infinity, // Sets the width to fill available horizontal space.
              color: Colors.orange[100], // Sets a light orange background color.
              child: Stack( // Positions its children relative to its edges.
                alignment: Alignment.center, // Aligns children in the stack to the center.
                children: <Widget>[ // The children of the Stack.
                  Container( // A background container.
                    width: 100, // Sets a fixed width.
                    height: 100, // Sets a fixed height.
                    color: Colors.orange[300], // Sets a medium orange background color.
                  ),
                  const Text( // Displays text over the container.
                    'Stack Overlap', // The text content.
                    style: TextStyle(color: Colors.white, fontSize: 16), // Styles the text.
                  ),
                  Positioned( // Positions a child of a Stack at a specific location.
                    bottom: 10, // Sets the bottom offset.
                    left: 10, // Sets the left offset.
                    child: Container( // A small container at a specific position.
                      width: 50, // Sets a fixed width.
                      height: 50, // Sets a fixed height.
                      color: Colors.orange[500], // Sets a dark orange background color.
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20), // Provides vertical spacing.

            // Expanded and Flexible
            _buildSectionTitle('Expanded and Flexible'), // Helper widget to display a section title.
            Container( // A container for demonstrating Expanded and Flexible.
              color: Colors.teal[100], // Sets a light teal background color.
              padding: const EdgeInsets.all(10), // Adds padding.
              child: Row( // Arranges its children horizontally.
                children: <Widget>[ // The children of the Row.
                  Container( // A fixed-size container.
                    color: Colors.teal[300], // Sets a medium teal background color.
                    width: 50, // Sets a fixed width.
                    height: 50, // Sets a fixed height.
                  ),
                  Expanded( // A widget that expands a child of a Row, Column, or Flex so that the child fills the available space.
                    child: Container( // A container that expands to fill available space.
                      color: Colors.teal[500], // Sets a darker teal background color.
                      height: 50, // Sets a fixed height.
                      child: const Center(child: Text('Expanded', style: TextStyle(color: Colors.white))), // Displays centered text.
                    ),
                  ),
                  Flexible( // A widget that controls how a child of a Row, Column, or Flex flexes.
                    flex: 1, // The flex factor. A higher flex factor means the child takes up more available space.
                    child: Container( // A container that flexes to fill available space.
                      color: Colors.teal[700], // Sets an even darker teal background color.
                      height: 50, // Sets a fixed height.
                      child: const Center(child: Text('Flexible', style: TextStyle(color: Colors.white))), // Displays centered text.
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20), // Provides vertical spacing.
          ],
        ),
      ),
    );
  }

  // Helper widget to build a section title.
  Widget _buildSectionTitle(String title) { // Defines a helper method to create a section title widget.
    return Padding( // Adds padding around the text.
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15), // Adds vertical and horizontal padding.
      child: Text( // Displays the title text.
        title, // The title string.
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold), // Styles the title text.
      ),
    );
  }
}
