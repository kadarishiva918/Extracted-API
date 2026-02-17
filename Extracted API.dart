void main() {
  // Simulate "extracted API data" using a List of Maps.
  // In a real application, this data would come from an HTTP request or database.
  final List<Map<String, dynamic>> apiData = [
    {'id': 1, 'name': 'Laptop', 'category': 'Electronics', 'price': 1200.0},
    {'id': 2, 'name': 'Mouse', 'category': 'Electronics', 'price': 25.0},
    {'id': 3, 'name': 'Keyboard', 'category': 'Electronics', 'price': 75.0},
    {'id': 4, 'name': 'Desk Chair', 'category': 'Furniture', 'price': 300.0},
    {'id': 5, 'name': 'Monitor', 'category': 'Electronics', 'price': 400.0},
    {'id': 6, 'name': 'Bookshelf', 'category': 'Furniture', 'price': 150.0},
    {'id': 7, 'name': 'Headphones', 'category': 'Audio', 'price': 150.0},
    {'id': 8, 'name': 'Microphone', 'category': 'Audio', 'price': 90.0},
    {'id': 9, 'name': 'Webcam', 'category': 'Electronics', 'price': 60.0},
    {'id': 10, 'name': 'Coffee Table', 'category': 'Furniture', 'price': 180.0},
    {'id': 11, 'name': 'Gaming PC', 'category': 'Electronics', 'price': 2500.0},
    {'id': 12, 'name': 'Speakers', 'category': 'Audio', 'price': 200.0},
  ];

  print('--- Original API Data ---');
  _printData(apiData);

  // 1. Data Filtering
  // Filter for items that are in the 'Electronics' category and have a price
  // greater than 100.0.
  final Iterable<Map<String, dynamic>> filteredDataIterable = apiData.where((
    item,
  ) {
    final String category = item['category'] as String;
    final double price = item['price'] as double;
    return category == 'Electronics' && price > 100.0;
  });

  // Convert the Iterable to a List if further operations require a concrete list,
  // or to use methods like 'sort' which modify the list in place.
  final List<Map<String, dynamic>> filteredData = filteredDataIterable.toList();

  print('\n--- Filtered Data (Electronics & Price > \$100) ---');
  _printData(filteredData);

  // 2. Data Sorting
  // Sort the filtered data by 'price' in ascending order.
  // The `sort` method modifies the list in place.
  filteredData.sort((a, b) {
    final double priceA = a['price'] as double;
    final double priceB = b['price'] as double;
    return priceA.compareTo(priceB); // Ascending order
  });

  print('\n--- Filtered and Sorted Data (by Price Ascending) ---');
  _printData(filteredData);

  // Example of another sort: Sort original data by 'name' alphabetically (descending)
  final List<Map<String, dynamic>> sortedByNameDescending = apiData.toList()
    ..sort((a, b) {
      final String nameA = a['name'] as String;
      final String nameB = b['name'] as String;
      return nameB.compareTo(nameA); // Descending order by name
    });

  print('\n--- Original Data Sorted by Name Descending ---');
  _printData(sortedByNameDescending);
}

/// Helper function to print a list of data maps in a readable format.
void _printData(List<Map<String, dynamic>> data) {
  if (data.isEmpty) {
    print('  No data available.');
    return;
  }
  for (final item in data) {
    print(
      '  ID: ${item['id']}, Name: ${item['name']}, Category: ${item['category']}, Price: \$${item['price'].toStringAsFixed(2)}',
    );
  }
}
