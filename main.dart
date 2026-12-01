
import 'dart:async';

// 1. Create a Listing class
class Listing {
  final String name;
  final String category;
  final String location;
  final String phone;
  final String? description;

  Listing({
    required this.name,
    required this.category,
    required this.location,
    required this.phone,
    this.description,
  });

  // Convert a listing into a Map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'location': location,
      'phone': phone,
      'description': description,
    };
  }

  void display() {
    print('Business: $name');
    print('Category: $category');
    print('Location: $location');
    print('Phone: $phone');
    print('Description: ${description ?? 'Not available'}');
    print('------------------------------');
  }
}

// 2. Create sample business listings
final List<Listing> sampleListings = [
  Listing(
    name: 'Ekai Fish Market',
    category: 'Food',
    location: 'Kalokol',
    phone: '0712345678',
    description: 'Fresh tilapia and fish products.',
  ),
  Listing(
    name: 'Nora Angich Boutique',
    category: 'Fashion',
    location: 'Lodwar',
    phone: '0723456789',
    description: 'Clothes, shoes and accessories.',
  ),
  Listing(
    name: 'Community Health Centre',
    category: 'Healthcare',
    location: 'Kakuma',
    phone: '0734567890',
    description: 'Community health services.',
  ),
  Listing(
    name: 'Lodwar Digital Services',
    category: 'Technology',
    location: 'Lodwar',
    phone: '0745678901',
    description: 'Computer and internet services.',
  ),
  Listing(
    name: 'Kalokol Grocery Shop',
    category: 'Food',
    location: 'Kalokol',
    phone: '0756789012',
  ),
];

// 3. Simulate loading data from an external source
Future<List<Listing>> loadListings() async {
  print('Loading community business listings...');

  await Future.delayed(const Duration(seconds: 2));

  print('Business data loaded successfully!\n');

  return sampleListings;
}

// 4. Display all listings
void displayListings(List<Listing> listings) {
  for (var listing in listings) {
    listing.display();
  }
}

// 5. Search listings by business name
List<Listing> searchListings(
    List<Listing> listings, String searchTerm) {
  return listings.where((listing) {
    return listing.name.toLowerCase().contains(
          searchTerm.toLowerCase(),
        );
  }).toList();
}

// 6. Filter listings by category
List<Listing> filterByCategory(
    List<Listing> listings, String category) {
  return listings.where((listing) {
    return listing.category.toLowerCase() ==
        category.toLowerCase();
  }).toList();
}

// 7. Sort listings alphabetically
void sortListings(List<Listing> listings) {
  listings.sort((a, b) => a.name.compareTo(b.name));
}

// 8. Generate reports using Maps and loops
void generateReports(List<Listing> listings) {
  print('\n===== COMMUNITY HUB REPORT =====');

  print('Total businesses: ${listings.length}');

  Map<String, int> categoryCounts = {};

  for (var listing in listings) {
    categoryCounts[listing.category] =
        (categoryCounts[listing.category] ?? 0) + 1;
  }

  print('\nBusinesses by category:');

  categoryCounts.forEach((category, count) {
    print('$category: $count');
  });

  print('================================');
}

// 9. Main program
Future<void> main() async {
  print('================================');
  print('  COMMUNITY HUB DIRECTORY');
  print('================================\n');

  // Load business data
  List<Listing> listings = await loadListings();

  // Display all businesses
  print('===== ALL BUSINESS LISTINGS =====');
  displayListings(listings);

  // Search for a business
  print('\n===== SEARCH RESULTS =====');
  var searchResults = searchListings(listings, 'Lodwar');
  displayListings(searchResults);

  // Filter businesses by category
  print('\n===== FOOD BUSINESSES =====');
  var foodBusinesses = filterByCategory(listings, 'Food');
  displayListings(foodBusinesses);

  // Sort businesses alphabetically
  print('\n===== SORTED BUSINESS LISTINGS =====');
  sortListings(listings);
  displayListings(listings);

  // Generate business reports
  generateReports(listings);

  // Demonstrate Map conversion
  print('\n===== LISTING AS A MAP =====');
  print(listings.first.toMap());

  print('\nCommunity Hub Directory completed successfully!');
}
