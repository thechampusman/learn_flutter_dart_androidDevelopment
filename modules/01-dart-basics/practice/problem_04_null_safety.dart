// Problem 4: Null Safety Challenge
// Handle nullable variables safely without crashes

void main() {
  // User profile data (some fields are null)
  String? firstName = "John";
  String? lastName = null;
  int? age = null;
  String? email = "john@example.com";
  String? phone = null;
  String? city = "New York";
  String? country = null;
  String? bio = null;
  
  int currentYear = 2026;
  
  // TODO Task 1: Display Full Name
  // Combine firstName and lastName
  // If lastName is null, just show firstName
  // If both null, show "Anonymous User"
  
  String fullName = "TODO";  // Fix this
  print("Full Name: $fullName");
  
  
  // TODO Task 2: Display Age or Default
  // Show age if available, otherwise "Age not provided"
  // Calculate birth year (currentYear - age)
  // If age is null, show "Birth year unknown"
  
  String ageDisplay = "TODO";  // Fix this
  print(ageDisplay);
  
  
  // TODO Task 3: Contact Information
  // Display email with character count
  // If email is null, show "No email (0 characters)"
  
  String emailDisplay = "TODO";  // Fix this
  print("Email: $emailDisplay");
  
  // Display phone or "No phone"
  String phoneDisplay = "TODO";  // Fix this
  print("Phone: $phoneDisplay");
  
  
  // TODO Task 4: Location String
  // Combine city and country
  // Handle all null combinations properly
  
  String location = "TODO";  // Fix this
  print("Location: $location");
  
  
  // TODO Task 5: Safe Chain Access
  // Get bio length safely
  // Get first character safely (bio?[0] or bio?.isNotEmpty check)
  
  int bioLength = 0;  // Fix this
  String firstChar = "N/A";  // Fix this
  print("Bio Length: $bioLength, First Character: $firstChar");
  
  
  print("\n=== Testing with different values ===");
  // TODO: Test with these variations:
  // 1. firstName: null, lastName: null
  // 2. firstName: "Jane", lastName: "Doe"
  // 3. age: 25
  // 4. city: null, country: "USA"
  // 5. bio: "I love Flutter!"
  
}
