
import '../lib/listing.dart';
import 'dart:async';

// Sample community business listings
final List<Listing> listings = [
  Listing(
    id: 1,
    name: 'Ekai Fish Market',
    category: 'Food',
    location: 'Kalokol',
    phone: '0712345678',
  ),
  Listing(
    id: 2,
    name: 'Margaret Fashion Shop',
    category: 'Clothing',
    location: 'Kakuma',
    phone: '0723456789',
  ),
  Listing(
    id: 3,
    name: 'Community Health Centre',
    category: 'Health',
    location: 'Lodwar',
  ),
  Listing(
    id: 4,
    name: 'Dod Electronics',
    category: 'Electronics',
    location: 'Garissa',
    phone: '0734567890',
  ),
  Listing(
    id: 5,
    name: 'Kakuma Grocery Store',
    category: 'Food',
    location: 'Kakuma',
    phone: '0745678901',
  ),
];

// 1. Display all listings
void displayListings(List<Listing> items) {
  for (var listing in items) {
    listing.display();
  }
}

// 2. Generate a report
void generateReport(List<Listing> items) {
  print('\n===== BUSINESS REPORT =====');
  print('Total businesses: ${items.length}');

  Map<String, int> categories = {};

  for (var listing in items) {
    categories[listing.category] =
        (categories[listing.category] ?? 0) + 1;
  }

  print('Businesses by category:');

  categories.forEach((category, count) {
    print('$category: $count');
  });
}

// 3. Filter listings by category
List<Listing> filterByCategory(
    List<Listing> items, String category) {
  return items
      .where((listing) =>
          listing.category.toLowerCase() ==
          category.toLowerCase())
      .toList();
}

// 4. Search for a business
Listing? searchListing(
    List<Listing> items, String name) {
  for (var listing in items) {
    if (listing.name.toLowerCase().contains(
        name.toLowerCase())) {
      return listing;
    }
  }
  return null;
}

// 5. Sort listings alphabetically
List<Listing> sortListings(List<Listing> items) {
  var sorted = List<Listing>.from(items);

  sorted.sort((a, b) =>
      a.name.compareTo(b.name));

  return sorted;
}

// 6. Simulate loading data asynchronously
Future<List<Listing>> loadListings() async {
  print('\nLoading business listings...');

  await Future.delayed(
      Duration(seconds: 2));

  print('Data loaded successfully!');

  return listings;
}

// Main program
Future<void> main() async {
  print('===== COMMUNITY HUB DIRECTORY =====');

  // Display all businesses
  print('\nALL BUSINESS LISTINGS');
  displayListings(listings);

  // Generate report
  generateReport(listings);

  // Filter businesses
  print('\nFOOD BUSINESSES');
  var foodBusinesses =
      filterByCategory(listings, 'Food');
  displayListings(foodBusinesses);

  // Search for a business
  print('\nSEARCH RESULTS');
  var result = searchListing(listings, 'Ekai');

  if (result != null) {
    result.display();
  } else {
    print('Business not found.');
  }

  // Sort businesses
  print('\nSORTED BUSINESS LIST');
  var sorted = sortListings(listings);
  displayListings(sorted);

  // Load data using Future
  print('\nASYNC DATA LOADING');
  var loadedListings = await loadListings();

  print('Loaded ${loadedListings.length} businesses.');
}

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
