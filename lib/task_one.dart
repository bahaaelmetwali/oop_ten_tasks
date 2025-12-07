// ignore_for_file: avoid_print

class Person {
  final String name;
  final int age;
  final String email;
  Person({required this.name, required this.age, required this.email});
  void showMethod() {
    print('name :$name');
    print('age :$age');
    print('email :$email');
  }
}
void main () {
  Person p1 = Person(name: 'bahaa', age: 24, email: 'bahaaelmetwali@gmail.com');
  p1.showMethod();

}