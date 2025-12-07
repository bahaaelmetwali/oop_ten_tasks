// ignore_for_file: avoid_print

mixin Printable {
void printData() ;
} 
class Student with Printable {
  final String name ; 
  final String grade ;
Student({required this.name,required this.grade});
@override
  void printData() {
print(name) ;
print(grade) ;
  }
}
void main (){  
  Student firstStudent = Student(name: 'bahaa', grade: 'excellent');
  firstStudent.printData();}