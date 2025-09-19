import 'dart:io';

void main(){
  List<int> numbers = [];
  int sum = 0;
  for(int i=0; i<6; i++){
    stdout.write("Enter a number: ");
    String? input = stdin.readLineSync();
    int? num = int.tryParse(input ?? "");

    if(num != null){
      numbers.add(num);
    } else {
      print("Invalid Input.");
      i--;
    }
  }

  for(int i = 0; i<6; i++){
    if(numbers[i] % 2 != 0){
      sum = sum + numbers[i];
    }
  }

  stdout.writeln("Sum of odd numbers is $sum.");

  int min = numbers[0];

  for(int i = 0; i<6; i++){
    if(numbers[i] < min){
      min = numbers[i];
    }
  }

  stdout.writeln("Smallest number is $min.");
}