void main() {
  sayHello();
  print(factorial(6));
  greet('John');
  greetUser(name: 'Ayu', age: 21);
  greetUser();
  print(add(3, 5));
}

// fungsi biasa
void sayHello() {
  print('Hello, Dart!');
}

// return value + rekursi
int factorial(int number) {
  if (number <= 0) {
    return 1;
  } else {
    return number * factorial(number - 1);
  }
}

// parameter
void greet(String name) {
  print('Hello $name');
}

// named parameter + default
void greetUser({String name = 'User', int age = 0}) {
  print('Hello $name, umur Anda $age tahun');
}

// arrow function
int add(int a, int b) => a + b;
