import 'dart:io';

// void main() {
//     stdout.write('Enter your name');
//     string? name = stdin.readlineSync();

//     print('Hello, $name');
// }

// void main() {
//     stdout.write('Enter your name');
//     string? name = stdin.readlineSync();

//     if (name != null && name.isNotEmpty){
//         print ('Nice to meeet you, $name')
//     }

// }

// void main () {
//     stdout.write('Enter your age');
//     String? ageInput = stdin.readlineSync();

//     if (ageInput != null) {
//         int? age = int.tryParse(ageInput);
//         if (age != null) {
//             print('you are $age years old')
//         }
//     }

// }

// 

// void main () {
//     stdout.write('Enter a 1st number');
//     String? aInput = stdin.readLineSync();
    
//     stdout.write('Enter a 2nd number');
//     String? bInput = stdin.readLineSync();

//     if (aInput == null || bInput == null) {
//         print('Missing Input');
//         return;
//     }

//     double? a = double.tryParse(aInput);
//     double? b = double.tryParse(bInput);

//     if (a == null || b == null) {
//         print('Enter a valid number');
//         return;
//     }
    
//     double sum = a + b;
//     print('Sum = $sum');

// }

// void main () {
//     stdout.write('Enter a 1st number');
//     double? a = double.tryParse(stdin.readLineSync() ?? '');
    
//     stdout.write('Enter a 2nd number');
//     double? b = double.tryParse(stdin.readLineSync() ?? '');
//     if (a == null || b == null) {
//         print('Invalid Number');
//         return;
//     }


//     stdout.write('Choose an operator (+,-,*,/):');
//     String? op = stdin.readLineSync();

//     if (op == '+') {
//         print('Result: ${a+b}');
//     } else if(op == '-') {
//         print('Result: ${a-b}');
//     } else if(op == '*') {
//         print('Result: ${a*b}');
//     } else if(op == '/') {
//        if(b == 0) {
//         print('cannot divide by zero');
//        } else{
//         print('Result: ${a/b}');
//        }
//     }
// }


// void main() {
//     stdout.write('Enter your age: ');
//     String? input = stdin.readLineSync();

//     int? age = int.tryParse(input ?? '');
//     if (age == null) {
//         print('Pls enter a valid number');
//         return;
//     }

//     if (age >= 10 && age <= 120) {
//         print('you are eligible to vote');
//     } else if  (age < 18 && age > 0) {
//         print('you are not eligible to vote');
//     } else {
//         print('Age value is not realistic');
//     }
// }


// void main() {
//     stdout.write('Enter a String value');
//     double? value = double.tryParse(stdin.readLineSync() ?? '');

//     if (value == null) {
//         print('after number');
//         return;
//     }

//     value += 10;
//     value *= 2;
//     value /= 10;

//     print('After operation, value = $value');
// }

// void main('how many numbers will you enter');
// int? count= int.tryParse(stdin.readLineSync() ?? '');

// if (count == null || count <= 0){
//     print('Invalid Number');
//     return;
// }

// List<int> numbers = [];

// for (int i = 0; i < count; i++) {
//     stdout.write('Enter a number ${i + 1}:');
//     int? n = int.tryParse(stdin.readLineSync() ?? '');

//     if (n == null) {
//         print('Invalid Number, using 0');
//         n = 0;
//     }
//     numbers.add(n);
// }

// int sum= 0;
// for (int n in numbers) {
//     sum += n;
// }

// double average = sum / numbers.length;
// print('Sum: $sum');
// print('Average: $average');
// print('Numbers: $numbers');
// }

void main() {
  bool running = true;

  while (running) {
    print('\n=== Simple Menu ===');
    print('1. Greet User');
    print('2. Add two numbers');
    print('3. Exit');

    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        greetUser();
        break;

      case '2':
        addTwoNumbers();
        break;

      case '3':
        running = false;
        print('Goodbye!');
        break;

      default:
        print('Invalid option');
    }
  }
}

void greetUser() {
  stdout.write('Enter your name: ');
  String? name = stdin.readLineSync();

  print('Hello, ${name ?? "User"}!');
}

void addTwoNumbers() {
  stdout.write('Enter first number: ');
  double num1 = double.parse(stdin.readLineSync()!);

  stdout.write('Enter second number: ');
  double num2 = double.parse(stdin.readLineSync()!);

  double sum = num1 + num2;

  print('Sum = $sum');
}
