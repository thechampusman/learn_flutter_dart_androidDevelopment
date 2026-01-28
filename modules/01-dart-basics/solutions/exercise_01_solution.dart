// Exercise 1: Variable Playground - SOLUTION
// Look at this ONLY after attempting yourself!

void main() {
  // 1. var with name
  var name = "John Doe";

  // 2. Explicit int for age
  int age = 28;

  // 3. Double for height
  double height = 1.75;

  // 4. Bool for developer status
  bool isDeveloper = true;

  // 5. Const for PI
  const double PI = 3.14159;

  // 6. Final with timestamp
  final currentTime = DateTime.now();

  // 7. Nullable String for middle name
  String? middleName = null; // or actual middle name

  // 8. Dynamic variable changing types
  dynamic value = 42;
  print("Dynamic as int: $value");
  value = "Now I'm a String";
  print("Dynamic as String: $value");

  // Print all variables
  print("\n=== My Variables ===");
  print("Name: $name");
  print("Age: $age");
  print("Height: $height meters");
  print("Is Developer: $isDeveloper");
  print("PI: $PI");
  print("Current Time: $currentTime");
  print("Middle Name: ${middleName ?? 'Not provided'}");

  // Try modifying const and final
  // PI = 3.14;  // ERROR! Cannot modify const
  // currentTime = DateTime.now();  // ERROR! Cannot modify final

  print("\n=== Key Learnings ===");
  print("✓ var infers type from initial value");
  print("✓ const is compile-time constant");
  print("✓ final is runtime constant");
  print("✓ ? makes variables nullable");
  print("✓ dynamic can change types");
}
