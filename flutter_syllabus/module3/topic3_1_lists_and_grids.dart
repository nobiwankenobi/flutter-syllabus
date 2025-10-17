/// Module 3: Advanced UI and Navigation
/// Topic 3.1: Lists and Grids

// This file demonstrates the use of ListView, GridView, Card, and ListTile for displaying lists and grids.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.

void main() { // The entry point of the Flutter application.
  runApp(const ListsAndGridsApp()); // Runs the root widget of the application.
}

class ListsAndGridsApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const ListsAndGridsApp({super.key}); // Constructor for ListsAndGridsApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return MaterialApp( // Provides Material Design app functionality.
      title: 'Lists and Grids', // The title of the application.
      theme: ThemeData( // Defines the visual theme for the application.
        primarySwatch: Colors.teal, // Sets the primary color swatch to teal.
      ),
      home: const ListGridScreen(), // Sets the initial screen of the app.
    );
  }
}

class ListGridScreen extends StatelessWidget { // Defines a StatelessWidget for displaying list and grid examples.
  const ListGridScreen({super.key}); // Constructor for ListGridScreen.

  final List<String> _items = const [ // A list of strings used as data for lists and grids.
    'Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5',
    'Item 6', 'Item 7', 'Item 8', 'Item 9', 'Item 10',
  ];

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Lists and Grids'), // The title of the app bar.
      ),
      body: SingleChildScrollView( // Allows the content to be scrollable if it exceeds the screen size.
        child: Column( // Arranges its children in a vertical array.
          children: <Widget>[ // The list of widgets to display in the column.
            _buildSectionTitle('ListView with ListTile'), // Helper widget to display a section title.
            SizedBox( // A box with a specified size.
              height: 250, // Sets a fixed height for the ListView.
              child: ListView.builder( // A scrollable list that builds its children on demand.
                itemCount: _items.length, // The number of items in the list.
                itemBuilder: (context, index) { // A callback that builds a widget for each item.
                  return Card( // A Material Design card.
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), // Sets horizontal and vertical margins.
                    elevation: 2, // Sets the shadow intensity below the card.
                    child: ListTile( // A single fixed-height row that contains text and an optional leading/trailing icon.
                      leading: const Icon(Icons.check_circle_outline, color: Colors.teal), // An icon displayed at the start of the list tile.
                      title: Text(_items[index]), // The primary text of the list tile.
                      subtitle: Text('Subtitle for ${_items[index]}'), // The secondary text of the list tile.
                      trailing: const Icon(Icons.arrow_forward_ios), // An icon displayed at the end of the list tile.
                      onTap: () { // Callback for when the list tile is tapped.
                        ScaffoldMessenger.of(context).showSnackBar( // Shows a SnackBar at the bottom of the screen.
                          SnackBar(content: Text('Tapped on ${_items[index]}')), // The content of the SnackBar.
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20), // Provides vertical spacing.

            _buildSectionTitle('GridView'), // Helper widget to display a section title.
            SizedBox( // A box with a specified size.
              height: 300, // Fixed height for GridView in a ScrollView.
              child: GridView.builder( // A scrollable, 2D array of widgets.
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount( // Controls the layout of the children within a GridView.
                  crossAxisCount: 2, // Two columns in the grid.
                  crossAxisSpacing: 10, // Spacing between columns.
                  mainAxisSpacing: 10, // Spacing between rows.
                  childAspectRatio: 3 / 2, // Width to height ratio of each grid item.
                ),
                itemCount: _items.length, // The total number of items in the grid.
                itemBuilder: (context, index) { // A callback that builds a widget for each item.
                  return Card( // A Material Design card for each grid item.
                    color: Colors.teal[100 * (index % 9 + 1)], // Sets a dynamic teal color based on the index.
                    child: Center( // Centers the child widget.
                      child: Text( // Displays the item text.
                        _items[index], // The item text content.
                        style: const TextStyle(color: Colors.white, fontSize: 16), // Styles the text with white color and font size.
                      ),
                    ),
                  );
                },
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
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal[800]), // Styles the title text.
      ),
    );
  }
}
