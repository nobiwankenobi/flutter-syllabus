/// Module 4: State Management
/// Topic 4.2: Provider

// This file demonstrates state management using the Provider package.
// It covers ChangeNotifier, ChangeNotifierProvider, Consumer, and Selector.

import 'package:flutter/material.dart'; // Imports the Flutter Material Design library.
import 'package:provider/provider.dart'; // Imports the Provider package for state management. Make sure to add `provider: ^6.0.0` (or latest) to your `pubspec.yaml`.

void main() { // The entry point of the Flutter application.
  runApp(const ProviderApp()); // Runs the root widget of the application.
}

class ProviderApp extends StatelessWidget { // Defines a StatelessWidget, which is immutable.
  const ProviderApp({super.key}); // Constructor for ProviderApp.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return ChangeNotifierProvider( // Provides an instance of `ChangeNotifier` to its descendants.
      create: (context) => Counter(), // Creates a new `Counter` instance.
      child: MaterialApp( // Provides Material Design app functionality (e.g., navigation, themes).
        title: 'Provider State Management', // The title of the application.
        theme: ThemeData( // Defines the visual theme for the application.
          primarySwatch: Colors.purple, // Sets the primary color swatch for the app to purple.
        ),
        home: const ProviderCounterScreen(), // Sets the initial screen of the app.
      ),
    );
  }
}

// ChangeNotifier: A simple class that can notify listeners of changes.
class Counter with ChangeNotifier { // Defines a `Counter` class that mixes in `ChangeNotifier` to enable change notifications.
  int _count = 0; // A private state variable to hold the counter value.

  int get count => _count; // A getter to expose the `_count` value publicly.

  void increment() { // A method to increment the counter.
    _count++; // Increments the counter value.
    notifyListeners(); // Notifies all registered listeners that the state has changed, triggering UI updates.
  }
}

class ProviderCounterScreen extends StatelessWidget { // Defines a StatelessWidget for the counter screen.
  const ProviderCounterScreen({super.key}); // Constructor for ProviderCounterScreen.

  @override // Indicates that this method overrides a method from its superclass.
  Widget build(BuildContext context) { // Describes the UI for this widget.
    return Scaffold( // Provides a basic Material Design visual structure.
      appBar: AppBar( // An app bar at the top of the screen.
        title: const Text('Provider State Management'), // The title of the app bar.
      ),
      body: Center( // Centers its child widget within itself.
        child: Column( // Arranges its children in a vertical array.
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically.
          children: <Widget>[ // The list of widgets to display in the column.
            const Text( // Displays a string of text.
              'You have pushed the button this many times:', // The text content.
            ),
            // Consumer: Rebuilds only when the Counter object changes.
            Consumer<Counter>( // A widget that rebuilds its `builder` method when the `Counter` model changes.
              builder: (context, counter, child) { // The builder function, receiving the `context`, `counter` instance, and an optional `child`.
                return Text( // Displays the current count.
                  '${counter.count}', // Accesses the `count` from the `Counter` instance.
                  style: Theme.of(context).textTheme.headlineMedium, // Applies a headline medium text style from the theme.
                );
              },
            ),
            const SizedBox(height: 20), // Provides vertical spacing.
            // Selector: More granular control over rebuilding. Only rebuilds if the selected value changes.
            Selector<Counter, int>( // A widget that rebuilds only when a specific part of the model (selected value) changes.
              selector: (context, counter) => counter.count, // Selects the `count` property from the `Counter` model.
              builder: (context, count, child) { // The builder function, receiving the `context`, `selected count` value, and an optional `child`.
                return Text( // Displays the selected count.
                  '(Selector says: $count)', // Displays the selected `count` value.
                  style: Theme.of(context).textTheme.titleLarge, // Applies a title large text style from the theme.
                );
              },
            ),
            const SizedBox(height: 30), // Provides vertical spacing.
            ElevatedButton( // A Material Design button.
              onPressed: () { // Callback function executed when the button is pressed.
                // Access the Counter instance and call increment.
                // listen: false ensures that this widget does not rebuild when Counter changes.
                Provider.of<Counter>(context, listen: false).increment(); // Accesses the `Counter` instance and calls `increment` without rebuilding this widget.
              },
              child: const Text('Increment Counter (with Provider)'), // Text displayed on the button.
            ),
          ],
        ),
      ),
    );
  }
}
