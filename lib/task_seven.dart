// ignore_for_file: avoid_print

abstract class PaymentStrategy {
  String paymentMethod();
}

class PayPal implements PaymentStrategy {
  @override
  String paymentMethod() {
    return 'done by Paybal';
  }
}

class CreditCard implements PaymentStrategy {
  @override
  String paymentMethod() {
    return 'done by CreditCard';
  }
}

class Cash implements PaymentStrategy {
  @override
  String paymentMethod() {
    return 'done by Cash';
  }
}

class Checkout {
  late PaymentStrategy paymentStrategy;
  Checkout({required this.paymentStrategy});
 changeStrategy ({required PaymentStrategy paymentStrategy}) {
  this.paymentStrategy = paymentStrategy ;
}
  void checkoutProcess({required int price}) {
    String payment = paymentStrategy.paymentMethod();
    print('$price $payment');
  }
}
void main () {
  Checkout checkout = Checkout(paymentStrategy: PayPal()) ;
  checkout.checkoutProcess(price: 120) ;
  checkout.changeStrategy(paymentStrategy: CreditCard());
  checkout.checkoutProcess(price: 150) ;
}
