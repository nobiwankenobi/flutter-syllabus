/// Module 1: Introduction to Flutter and Dart
/// Topic 1.2: Dart Programming Fundamentals

// This file covers the fundamental concepts of Dart programming.

void main() { // The entry point of the Dart program.
  // Variables and Data Types
  String name = "Alice"; // Declares a variable `name` of type String and initializes it.
  int age = 30; // Declares an integer variable `age`.
  double height = 1.75; // Declares a double-precision floating-point variable `height`.
  bool isStudent = false; // Declares a boolean variable `isStudent`.
  var city = "New York"; // Uses `var` for type inference; Dart infers `city` as String.
  dynamic hobby = "Reading"; // Declares a `dynamic` variable, whose type can change at runtime.

  print("Name: $name, Age: $age, Height: $height, Student: $isStudent, City: $city, Hobby: $hobby"); // Prints the values of the variables to the console.

  // Operators
  int a = 10; // Initializes integer `a`.
  int b = 3; // Initializes integer `b`.
  print("Addition: ${a + b}"); // Demonstrates addition operator.
  print("Subtraction: ${a - b}"); // Demonstrates subtraction operator.
  print("Multiplication: ${a * b}"); // Demonstrates multiplication operator.
  print("Division: ${a / b}"); // Demonstrates division operator; result is always a double.
  print("Integer Division: ${a ~/ b}"); // Demonstrates integer division operator.
  print("Modulo: ${a % b}"); // Demonstrates modulo operator (remainder).

  // Control Flow: if/else
  if (age >= 18) { // Checks if the condition `age >= 18` is true.
    print("$name is an adult."); // Executes if the condition is true.
  } else { // Executes if the condition is false.
    print("$name is a minor."); // Executes if the condition is false.
  }

  // Control Flow: switch
  String grade = "B"; // Initializes a String variable `grade`.
  switch (grade) { // Starts a switch statement to compare `grade` with various cases.
    case "A": // Case for when `grade` is "A".
      print("Excellent!"); // Prints this message.
      break; // Exits the switch statement.
    case "B": // Case for when `grade` is "B".
      print("Good!"); // Prints this message.
      break; // Exits the switch statement.
    default: // Default case if no other case matches.
      print("Needs improvement."); // Prints this message.
  }

  // Control Flow: for loop
  for (int i = 0; i < 3; i++) { // A for loop that iterates 3 times.
    print("Loop iteration: $i"); // Prints the current iteration number.
  }

  // Control Flow: while loop
  int count = 0; // Initializes a counter variable.
  while (count < 2) { // A while loop that continues as long as `count` is less than 2.
    print("While loop count: $count"); // Prints the current count.
    count++; // Increments the counter.
  }

  // Functions
  greet("Bob"); // Calls the `greet` function with "Bob" as an argument.
  print("Sum: ${add(5, 7)}"); // Calls the `add` function and prints its returned value.

  // Classes and Objects
  var dog = Dog("Buddy", 5); // Creates an instance of the `Dog` class.
  dog.bark(); // Calls the `bark` method on the `dog` object.
  dog.age = 6; // Uses the setter to update the `_age` of the dog.
  print("Dog's new age: ${dog.age}"); // Uses the getter to retrieve and print the dog's age.

  // Asynchronous Programming: Futures
  fetchUserData().then((data) { // Calls an asynchronous function `fetchUserData` which returns a Future, then handles its successful completion.
    print("Fetched user data: $data"); // Prints the data received from the Future.
  }).catchError((error) { // Handles any errors that occur during the Future's execution.
    print("Error fetching user data: $error"); // Prints the error message.
  });

  // Asynchronous Programming: async/await
  callAsyncFunction(); // Calls an asynchronous function using async/await syntax.
}

// Function with no return type (void)
void greet(String personName) { // Defines a function `greet` that takes a String and returns nothing.
  print("Hello, $personName!"); // Prints a greeting message.
}

// Function with return type
int add(int num1, int num2) { // Defines a function `add` that takes two integers and returns their sum.
  return num1 + num2; // Returns the sum of the two numbers.
}

// Class definition
class Dog { // Defines a new class named `Dog`.
  String name; // Declares an instance variable `name` of type String.
  int _age; // Declares a private instance variable `_age` of type int (conventionally prefixed with `_`).

  Dog(this.name, this._age); // Constructor for the `Dog` class, using shorthand for initializing instance variables.

  void bark() { // Defines a method `bark` for the `Dog` class.
    print("$name says Woof!"); // Prints a barking message including the dog's name.
  }

  // Getter for age
  int get age => _age; // Defines a getter for the `_age` property, allowing read access.

  // Setter for age
  set age(int newAge) { // Defines a setter for the `_age` property, allowing write access with validation.
    if (newAge > 0) { // Checks if the new age is a positive value.
      _age = newAge; // Updates the private `_age` variable if the condition is met.
    }
  }
}

// Simulating an asynchronous operation with Future
Future<String> fetchUserData() { // Defines an asynchronous function that returns a Future of type String.
  return Future.delayed(Duration(seconds: 2), () => "User data from server"); // Returns a Future that completes after a 2-second delay with a string value.
}

// Using async/await
Future<void> callAsyncFunction() async { // Defines an asynchronous function using the `async` keyword.
  print("Starting async operation..."); // Prints a message indicating the start of an async operation.
  String result = await fetchUserData(); // Awaits the completion of `fetchUserData` and stores its result.
  print("Async operation finished with result: $result"); // Prints the result of the asynchronous operation.
}
