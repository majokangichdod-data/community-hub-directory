
void printStallCard({
  required String seller,
  required String location,
  required double pricePerKg,
}) {
  print('===== MARKET STALL CARD =====');
  print('Seller: $seller');
  print('Location: $location');
  print('Price per kg: KSh $pricePerKg');
  print('=============================');
}

double calculatePrice(int kilograms, double pricePerKg) {
  if (kilograms >= 10) {
    return (kilograms - kilograms ~/ 10) * pricePerKg;
  }
  return kilograms * pricePerKg;
}

void printPriceList(double pricePerKg) {
  print('\nPRICE LIST');
  for (int kg = 1; kg <= 10; kg++) {
    print('$kg kg = KSh ${calculatePrice(kg, pricePerKg)}');
  }
}

void printSavings(double pricePerKg) {
  print('\nSAVINGS');
  for (int kg = 10; kg <= 30; kg += 10) {
    double normalPrice = kg * pricePerKg;
    double discountedPrice = calculatePrice(kg, pricePerKg);
    print('$kg kg: You save KSh ${normalPrice - discountedPrice}');
  }
}

void main() {
  const double pricePerKg = 500;

  printStallCard(
    seller: 'Ekai',
    location: 'Kalokol',
    pricePerKg: pricePerKg,
  );

  printPriceList(pricePerKg);
  printSavings(pricePerKg);
}
