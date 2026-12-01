
class Listing {
  final int id;
  final String name;
  final String category;
  final String location;
  final String? phone;

  Listing({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    this.phone,
  });

  void display() {
    print('Business: $name');
    print('Category: $category');
    print('Location: $location');
    print('Phone: ${phone ?? "Not available"}');
    print('---------------------------');
  }
}
