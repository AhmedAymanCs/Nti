class Assignment2 {
  static void calcTotalPrice(List<Map<String, dynamic>> items) {
    double totalPrice = 0.0;
    for (var item in items) {
      double pricePerItem =
          item['price'] * item['quantity']; // Calculate price for each item
      print(
        'Price of ${item['quantity']} ${item['name']}: \$${pricePerItem.toStringAsFixed(2)}',
      );
      totalPrice += pricePerItem; // Calculate total price of all items
    }
    print('Total price of all items: \$${totalPrice.toStringAsFixed(2)}');
    if (totalPrice > 80) {
      totalPrice *= 0.9; // Apply 10% discount
      print('After discount : \$ ${totalPrice.toStringAsFixed(2)}');
    }
  }
}
