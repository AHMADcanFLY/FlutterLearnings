import 'dart:io';
void main()
{
  double? cost;

  String? designation ;

  print("Enter the designation of the employee (A/B/C or other): ");
  designation = stdin.readLineSync()!;

  cost = calculateCost(designation);
  print("The cost of the employee with designation $designation is: \$${cost.toStringAsFixed(2)}");


  
}

double calculateCost(String designation) {
  double cost = 0.0;

  switch (designation.toUpperCase()) {
    case 'A':
      cost = 10000;
      break;
    case 'B':
      cost = 8000;
      break;
    case 'C':
      cost = 6000;
      break;
    default:
      cost = 4000;
      break;
  }

  return cost;
}