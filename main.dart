
import 'dart:async';

// Step 1: Create the Listing class
class Listing {
  String name;
  String category;
  String location;
  String? phone;
  String? website;
  String? email;

  Listing({
    required this.name,
    required this.category,
    required this.location,
    this.phone,
    this.website,
    this.email,
  });

  void display() {
    print('Business: $name');
    print('Category: $category');
    print('Location: $location');
    print('Phone: ${phone ?? 'Not available'}');
    print('Website: ${website ?? 'Not available'}');
    print('Email: ${email ?? 'Not available'}');
    print('--------------------------');
  }
}

// Step 2: Create business listings
List<Listing> listings = [
  Listing(
    name: 'Nora Angich Boutique',
    category: 'Fashion',
    location: 'Kakuma',
    phone: '0712345678',
    website: 'www.noraangich.com',
    email: 'info@noraangich.com',
  ),
  Listing(
    name: 'Ekai Fish Market',
    category: 'Food',
    location: 'Kalokol',
    phone: '0723456789',
  ),
  Listing(
    name: 'Community Health Centre',
    category: 'Health',
    location: 'Kakuma',
    phone: '0734567890',
    email: 'health@example.com',
  ),
  Listing(
    name: 'Kakuma Learning Centre',
    category: 'Education',
    location: 'Kakuma',
    website: 'www.learning.example',
  ),
  Listing(
    name: 'Lodwar Fresh Foods',
    category: 'Food',
    location: 'Lodwar',
    phone: '0745678901',
  ),
];

// Step 3: Generate a report using a loop
void generateReport() {
  print('\n===== COMMUNITY BUSINESS DIRECTORY =====');

  for (var listing in listings) {
    listing.display();
  }

  print('Total businesses: ${listings.length}');
}

// Step 4: Filter businesses by category
void filterByCategory(String category) {
  print('\n===== FILTER: $category =====');

  for (var listing in listings) {
    if (listing.category.toLowerCase() ==
        category.toLowerCase()) {
      listing.display();
    }
  }
}

// Step 5: Search businesses by name
void searchBusiness(String name) {
  print('\n===== SEARCH RESULTS =====');

  bool found = false;

  for (var listing in listings) {
    if (listing.name.toLowerCase().contains(
        name.toLowerCase())) {
      listing.display();
      found = true;
    }
  }

  if (!found) {
    print('No business found.');
  }
}

// Step 6: Sort businesses alphabetically
void sortListings() {
  listings.sort(
    (a, b) => a.name.compareTo(b.name),
  );

  print('\n===== SORTED BUSINESSES =====');

  for (var listing in listings) {
    print(listing.name);
  }
}

// Step 7: Simulate loading data using Future
Future<void> loadData() async {
  print('\nLoading community business directory...');

  await Future.delayed(Duration(seconds: 2));

  print('Success! Business directory loaded.');
}

// Step 8: Main program
Future<void> main() async {
  await loadData();

  generateReport();

  filterByCategory('Food');

  searchBusiness('Nora');

  sortListings();

  print('\n===== DIRECTORY COMPLETE =====');
}
