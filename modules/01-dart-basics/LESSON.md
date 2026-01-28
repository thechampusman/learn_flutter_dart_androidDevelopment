# Module 1: Dart Basics - Variables, Data Types & Operators

## 🎯 Learning Objectives
By the end of this module, you will:
1. Understand Dart's type system
2. Master variable declarations
3. Work with all primitive data types
4. Use operators effectively
5. Understand null safety

---

## 📖 Theory

### 1. Variables in Dart

#### Declaration Methods
```dart
// 1. var - Type inference
var name = "John";  // Inferred as String

// 2. Explicit type
String city = "New York";

// 3. dynamic - Can change type
dynamic value = 10;
value = "Now a string";  // Valid

// 4. const - Compile-time constant
const PI = 3.14159;

// 5. final - Runtime constant
final currentTime = DateTime.now();
```

#### Key Differences
- **var**: Type inferred at declaration, cannot change
- **dynamic**: Type can change at runtime
- **const**: Compile-time constant (immutable)
- **final**: Runtime constant (immutable after initialization)

---

### 2. Data Types

#### Primitive Types
```dart
// Numbers
int age = 25;           // Integers
double price = 99.99;   // Floating point
num quantity = 10;      // Can be int or double

// Strings
String message = "Hello";
String multiline = '''
  This is a
  multiline string
''';

// Booleans
bool isActive = true;
bool isCompleted = false;

// Null
String? nullableString = null;  // Can be null
String nonNullString = "Never null";  // Cannot be null
```

#### Collection Types (Preview)
```dart
List<int> numbers = [1, 2, 3];
Set<String> uniqueNames = {'Alice', 'Bob'};
Map<String, int> ages = {'Alice': 25, 'Bob': 30};
```

---

### 3. Operators

#### Arithmetic Operators
```dart
int a = 10, b = 3;

print(a + b);   // 13 - Addition
print(a - b);   // 7  - Subtraction
print(a * b);   // 30 - Multiplication
print(a / b);   // 3.333... - Division (returns double)
print(a ~/ b);  // 3  - Integer division
print(a % b);   // 1  - Modulus (remainder)
```

#### Comparison Operators
```dart
print(5 == 5);   // true  - Equal to
print(5 != 3);   // true  - Not equal to
print(5 > 3);    // true  - Greater than
print(5 < 3);    // false - Less than
print(5 >= 5);   // true  - Greater than or equal
print(3 <= 5);   // true  - Less than or equal
```

#### Logical Operators
```dart
bool a = true, b = false;

print(a && b);   // false - AND (both must be true)
print(a || b);   // true  - OR (at least one true)
print(!a);       // false - NOT (negation)
```

#### Assignment Operators
```dart
int x = 10;
x += 5;   // x = x + 5  → 15
x -= 3;   // x = x - 3  → 12
x *= 2;   // x = x * 2  → 24
x ~/= 4;  // x = x ~/ 4 → 6
x %= 4;   // x = x % 4  → 2
```

#### Null-Aware Operators
```dart
// ?? - Null coalescing
String? name = null;
String displayName = name ?? "  ";  // "Guest"

// ??= - Null-aware assignment
name ??= "Default";  // Assigns only if null

// ?. - Null-aware access
String? text = null;
int? length = text?.length;  // null (no error)
```

##### 📝 Detailed Explanation (Added: Jan 19, 2026)

**1. `??` - Null Coalescing (The "or else" operator)**

Simple meaning: "Use this value, BUT if it's null, use this backup value instead"

```dart
String? name = null;
String displayName = name ?? "Guest";
// Reads as: "Use name, but if name is null, use 'Guest'"
// Result: displayName = "Guest"

// If name has a value:
String? userName = "John";
String display = userName ?? "Anonymous";
// Since userName is NOT null, use it
// Result: display = "John"
```

**Real-world example:**
```dart
// User might not have a profile picture
String? profilePic = getUserProfilePicture();  // might return null
String imageUrl = profilePic ?? "default_avatar.png";
// If user has no pic, use default image
```

---

**2. `??=` - Null-Aware Assignment (Assign only if null)**

Simple meaning: "If the variable is null, THEN assign it a value. Otherwise, leave it alone"

```dart
String? name = null;
name ??= "Default";
// Reads as: "If name is null, set it to 'Default'"
// Result: name = "Default"

name ??= "Another Value";
// name is ALREADY "Default" (not null), so DON'T change it
// Result: name still = "Default"
```

**Step-by-step:**
```dart
String? username;  // null initially
print(username);  // prints: null

username ??= "Guest123";  // null, so assign
print(username);  // prints: Guest123

username ??= "NewUser";  // NOT null, so ignore this
print(username);  // prints: Guest123 (unchanged)
```

---

**3. `?.` - Safe Navigation (Prevent crashes)**

Simple meaning: "Try to access this property, but if the object is null, just return null instead of crashing"

```dart
String? text = null;
int? length = text?.length;  // Safe! Returns null
// Without '?.' it would CRASH: text.length ❌

// When text has a value:
String? text2 = "Hello";
int? length2 = text2?.length;  // Works! Returns 5
```

**The problem it solves:**
```dart
// ❌ WITHOUT safe navigation (DANGEROUS):
String? message = getMessageFromServer();
// int len = message.length;  // CRASH if message is null!

// ✅ WITH safe navigation (SAFE):
String? message = getMessageFromServer();
int? len = message?.length;  // Returns null if message is null
int safeLen = message?.length ?? 0;  // Returns 0 if null
```

**Complete Example - All Three Together:**
```dart
void main() {
  String? username;  // Not set yet (null)
  String? bio;       // Not set yet (null)
  
  // 1. Use ?? to provide default
  print("Welcome, ${username ?? 'Anonymous'}!");
  // Output: "Welcome, Anonymous!"
  
  // 2. Use ??= to set default only if null
  username ??= "user_123";
  print("Username: $username");  // "user_123"
  
  username ??= "ignored";  // Won't change (already set)
  print("Username: $username");  // Still "user_123"
  
  // 3. Use ?. to safely access
  print("Bio length: ${bio?.length ?? 0}");  // 0 (bio is null)
  
  bio = "Flutter developer";
  print("Bio length: ${bio?.length ?? 0}");  // 17
}
```

**Quick Reference Table:**

| Operator | Meaning | Example | Result |
|----------|---------|---------|--------|
| `??` | Use left OR right if left is null | `null ?? "Guest"` | `"Guest"` |
| `??=` | Assign only if currently null | `x ??= 5` (x is null) | `x = 5` |
| `?.` | Access safely, return null if object null | `null?.length` | `null` |

---

## 💻 Hands-On Practice

### Exercise 1: Variable Playground
Create a file `exercise_01.dart` and experiment with variables.

**Task**: Declare variables of each type and print them.

### Exercise 2: Type Conversion
```dart
// String to int
String strNum = "42";
int num = int.parse(strNum);

// int to String
int value = 100;
String strValue = value.toString();

// String to double
String strPrice = "19.99";
double price = double.parse(strPrice);
```

### Exercise 3: Operator Practice
Write a program that:
1. Takes two numbers
2. Performs all arithmetic operations
3. Displays results

### Exercise 4: Null Safety
```dart
// Fix these issues:
String? username;
// print(username.length);  // Error!

// Solution 1: Null check
if (username != null) {
  print(username.length);
}

// Solution 2: Null-aware
print(username?.length ?? 0);

// Solution 3: Force unwrap (use cautiously!)
print(username!.length);  // Throws if null
```

---

## 🎯 Practice Problems

### Problem 1: Temperature Converter
Write a program that converts Celsius to Fahrenheit.
- Formula: F = (C × 9/5) + 32
- Test with: 0°C, 25°C, 100°C

### Problem 2: BMI Calculator
Calculate Body Mass Index.
- Formula: BMI = weight(kg) / (height(m))²
- Categorize: Underweight (<18.5), Normal (18.5-24.9), Overweight (>25)

### Problem 3: Compound Interest
Calculate compound interest.
- Formula: A = P(1 + r/n)^(nt)
- P = principal, r = rate, n = times compounded, t = time

### Problem 4: Null Safety Challenge
Given nullable variables, safely extract and display information without crashes.

---

## 🧠 Interview Questions

### Conceptual
1. What's the difference between `const` and `final`?
2. When should you use `var` vs explicit types?
3. Explain Dart's null safety system.
4. What's the difference between `==` and `identical()`?

### Coding
1. Write a function to swap two variables without a temp variable.
2. Find the maximum of three numbers without using if-else.
3. Implement a null-safe string length checker.

---

## ✅ Completion Checklist
- [ ] Read and understand all theory
- [ ] Complete Exercise 1-4
- [ ] Solve all 4 practice problems
- [ ] Answer interview questions
- [ ] Can explain concepts to someone else
- [ ] Ready to move to Module 2

---

## 📝 Notes
(Add your learnings, questions, and observations here)

