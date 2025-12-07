// ignore_for_file: avoid_print


class Car extends Vehicle {
  final bool isAutomatic;
  Car({
    required this.isAutomatic,
    required super.color,
    required super.numberOfWheels,
  });
 
  @override
  void startEngine() {
print('car is started') ;
  }
}
class MotorCycle extends Vehicle{
  final bool isScooter;
  MotorCycle({
    required this.isScooter,
    required super.color,
    required super.numberOfWheels,
  });
 
  @override
  void startEngine() {
print('MotorCycle is started') ;
  }
}
abstract class Vehicle {
  final int numberOfWheels ;
  final String color ;
  Vehicle({required this.numberOfWheels,required this.color}) ;
 void startEngine() ;
}
void main () {
    Car car = Car(isAutomatic: true, color: 'red', numberOfWheels: 4);
  car.startEngine();
  MotorCycle scooter = MotorCycle(
    isScooter: true,
    color: 'red',
    numberOfWheels: 2,
  );
  scooter.startEngine();

}