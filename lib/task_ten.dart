// ignore_for_file: avoid_print

class CartItems {
  final String productName;
  final int price;
  CartItems({required this.productName, required this.price});
}

class Total {
  List<CartItems> items = [];
  void addProduct(CartItems cartItems) {
    items.add(cartItems);
  }

  int calculateBeforeDiscount() {
    int total = 0;
    for (var singleProduct in items) {
      total = total + singleProduct.price;
    }
    return total;
  }
}

abstract class DiscountStrategy {
  double discountAmount();
}

class GoldDiscount implements DiscountStrategy {
  @override
  double discountAmount() {
    return .1;
  }
}

class SilverDiscount implements DiscountStrategy {
  @override
  double discountAmount() {
    return .05;
  }
}

class NoDiscount implements DiscountStrategy {
  @override
  double discountAmount() {
    return 0;
  }
}

class Payment {
  final Total total;
  late DiscountStrategy discountStrategy;
  Payment({required this.total});
  double priceAfterDiscount() {
    double totalAfterDiscount =
        total.calculateBeforeDiscount() *
        (1 - discountStrategy.discountAmount());
    return totalAfterDiscount;
  }
}

void main() {
  final List<CartItems> allProducts = [
    CartItems(productName: 'fish', price: 150),
    CartItems(productName: 'cheese', price: 100),
    CartItems(productName: 'water', price: 200),
    CartItems(productName: 'fish', price: 100),
    CartItems(productName: 'chocolate', price: 250),
    CartItems(productName: 'cocacola', price: 75),
    CartItems(productName: 'late', price: 150),
  ];
  Total totalforBahaa = Total();
  totalforBahaa.addProduct(allProducts[1]);
  totalforBahaa.addProduct(allProducts[0]);
  totalforBahaa.addProduct(allProducts[4]);
  totalforBahaa.addProduct(allProducts[5]);

  final totalPriceBeforeDisc = totalforBahaa.calculateBeforeDiscount();
  print('total before discount:$totalPriceBeforeDisc');

  Payment payment = Payment(total: totalforBahaa);

  if (totalPriceBeforeDisc > 1000) {
    payment.discountStrategy = GoldDiscount();
  } else if (totalPriceBeforeDisc > 500) {
    payment.discountStrategy = SilverDiscount();
  } else {
    payment.discountStrategy = NoDiscount();
  }
  print('total after discount:${payment.priceAfterDiscount()}');
}
