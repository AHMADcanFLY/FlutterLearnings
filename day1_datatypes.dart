void main()
{
  //hello world
  print("Hello World");

  //print method
  print("Welcome to Dart Programming");
  print(2+2.2);
  print(true);
  int age=20;
  String name="Ahmad";  
  print("My name is $name ${name.length} characters long and my age is $age years ${age.isEven} \$dollar signs.");
  
  //datatypes
  int a=1;
  print(a);
  double b=2.2;
  print(b);
  String c='AHMAD';
  print(c);
  bool d=true;
  print(d);
  var e=1;
  print(e);
  dynamic f='Dart Programming';
  print(f);
  f=2.3;
  print(f);
  const gravity=9.8; //this type fixed value at compile time
  print(gravity);
  final time=DateTime.now(); // its value is fixed at runtime
  print(time);
  List<int> numbers=[1,2,3,4,5]; //dynamic size list
  print(numbers[1]);
  print("Length of list is: ${numbers.length}");
  numbers.add(6);
  print("Updated list is: $numbers");

  //nullsafety
  int? nullableInt;
  nullableInt = null;
  print("Nullable integer value: $nullableInt");
  print('${nullableInt?.isEven??"Value is null"}');
  nullableInt = 10;
  print("Updated nullable integer value: $nullableInt");
  print('${nullableInt.isEven}'); //null check operator is not needed here

  //if else statement
  int number=7;
  if(number%2==0)
  {
    print("$number is even");
  }
  else
  {
    print("$number is odd");
  }

  //shorthand if else
  int num=10;
  String result= (num%2==0) ? "Even" : "Odd";
  print("The number $num is $result");

  //switch case
  String grade='B';
  switch(grade)
  {
    case 'A':
      print("Excellent");
      break;
    case 'B':
      print("Very Good");
      break;
    case 'C':
      print("Good");
      break;
    default:
      print("Needs Improvement");
  }

  //practice set 1 at C:\dart\PracticeSet1.dart

  //loops
  for(int i=1;i<=5;i++) //for loop
  {
    print("Iteration $i");
  }
  int j=1;
  while(j<=5) //while loop
  {
    print("While Loop Iteration $j");
    j++;
  }
  {
    print("While Loop Iteration $j");
    j++;
  }
  int k=1;
  do  //do while loop
  {
    print("Do While Loop Iteration $k");
    k++;
  }while(k<=5);

  //functions
  int sum(int a, int b) {  
    return a + b;
  }
  int sumResult=sum(5,10);
  print("Sum of 5 and 10 is: $sumResult");

  //nullable function
  String? nullableString() {
    return null;
  }
  print(nullableString());

  //multivalue return function
  (int,String) AgeAndName() {
    return (25, "Ahmad");
  } 
  var person=AgeAndName(); //storing returned record in variable for relative type
  print("Name: ${person.$2}, Age: ${person.$1}"); //access to record fields using $fieldNumber

  //argumented function
  void greetUser(String name, int? age) {
    print("Hello, $name!");
    if (age != null) {
      print("You are $age years old.");
    }
  }
  greetUser("Ahmad",20);

  //positional and named parameters
  void displayInfo(String name, {int? age, String? city}) {
    print("Name: $name");
    if (age != null) {
      print("Age: $age");
    }
    if (city != null) {
      print("City: $city");
    }
  }
}