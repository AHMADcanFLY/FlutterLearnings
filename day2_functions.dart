void main()
{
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

  //multivalue return function/records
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

  //function without datatype
  withoutDatatypeFunction(age) //datatypes are dynamic by default
  {
    return age*2;
  }
  print("Age doubled is: ${withoutDatatypeFunction(20)}");

  //positional , required and named parameters/arguments
  void displayInfo(String name, {required age, String? city}) {
    print("Name: $name");
    if (age != null) {
      print("Age: $age");
    }
    if (city != null) {
      print("City: $city");
    }
  }
  displayInfo('ahmad',age:19,city:'karachi');
  displayInfo('ali', age: 19);

  //named records
  ({int name,String age}) namedRecord() {
    return (name: 30, age: "Ahmad");
  }
  var personInfo=namedRecord();
  print('Name : ${personInfo.name} , Age ${personInfo.age}');

  //Function returning function
  Function functionreturningFunction()
  {
    return () {
      print("Function returning function");
  }; 
  }

  Function frf=functionreturningFunction();
  frf();
}