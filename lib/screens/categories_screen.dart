import 'package:flutter/material.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> with TickerProviderStateMixin {
  int _selectedCategoryIndex = 0;
  int _selectedSubCategoryIndex = 0;

  // Expanded Data Structure - 15 Main Categories + 10 New Ones
  final List<Map<String, dynamic>> _mainCategories = [
    {
      "name": "Groceries",
      "icon": Icons.shopping_basket,
      "color": const Color(0xFF4CAF50),
      "subCategories": [
        {"name": "Fruits & Veg", "icon": Icons.local_florist, "items": 28},
        {"name": "Dairy & Eggs", "icon": Icons.local_drink, "items": 15},
        {"name": "Bakery", "icon": Icons.cake, "items": 22},
        {"name": "Meat", "icon": Icons.local_mall, "items": 18},
        {"name": "Snacks", "icon": Icons.fastfood, "items": 35},
        {"name": "Beverages", "icon": Icons.local_bar, "items": 25},
        {"name": "Spices", "icon": Icons.whatshot, "items": 42},
        {"name": "Oil & Ghee", "icon": Icons.opacity, "items": 12},
      ]
    },
    {
      "name": "Electronics",
      "icon": Icons.bolt,
      "color": const Color(0xFF2196F3),
      "subCategories": [
        {"name": "Phones", "icon": Icons.phone_android, "items": 45},
        {"name": "Laptops", "icon": Icons.laptop, "items": 32},
        {"name": "Audio", "icon": Icons.headphones, "items": 28},
        {"name": "Watches", "icon": Icons.watch, "items": 19},
        {"name": "Cameras", "icon": Icons.photo_camera, "items": 24},
        {"name": "Gaming", "icon": Icons.videogame_asset, "items": 37},
        {"name": "Accessories", "icon": Icons.devices, "items": 56},
        {"name": "Appliances", "icon": Icons.home_repair_service, "items": 41},
      ]
    },
    {
      "name": "Beauty",
      "icon": Icons.face,
      "color": const Color(0xFFE91E63),
      "subCategories": [
        {"name": "Skincare", "icon": Icons.wash, "items": 38},
        {"name": "Makeup", "icon": Icons.palette, "items": 52},
        {"name": "Haircare", "icon": Icons.content_cut, "items": 29},
        {"name": "Fragrance", "icon": Icons.local_activity, "items": 22},
        {"name": "Nail Care", "icon": Icons.brush, "items": 18},
        {"name": "Men Grooming", "icon": Icons.man, "items": 25},
        {"name": "Body Care", "icon": Icons.bathroom, "items": 33},
        {"name": "Tools", "icon": Icons.build, "items": 27},
      ]
    },
    // 10 NEW SECTIONS ADDED
    {
      "name": "Household",
      "icon": Icons.home,
      "color": const Color(0xFFFF9800),
      "subCategories": [
        {"name": "Cleaning", "icon": Icons.cleaning_services, "items": 44},
        {"name": "Kitchenware", "icon": Icons.kitchen, "items": 39},
        {"name": "Bedding", "icon": Icons.bed, "items": 28},
        {"name": "Bathroom", "icon": Icons.bathtub, "items": 35},
        {"name": "Storage", "icon": Icons.inventory_2, "items": 47},
        {"name": "Laundry", "icon": Icons.local_laundry_service, "items": 26},
        {"name": "Decor", "icon": Icons.baby_changing_station, "items": 33},
        {"name": "Lighting", "icon": Icons.lightbulb, "items": 21},
      ]
    },
    {
      "name": "Pet Care",
      "icon": Icons.pets,
      "color": const Color(0xFF9C27B0),
      "subCategories": [
        {"name": "Dog Food", "icon": Icons.pets, "items": 31},
        {"name": "Cat Food", "icon": Icons.pets, "items": 27},
        {"name": "Toys", "icon": Icons.toys, "items": 42},
        {"name": "Grooming", "icon": Icons.content_cut, "items": 19},
        {"name": "Beds", "icon": Icons.bed, "items": 15},
        {"name": "Health", "icon": Icons.medical_services, "items": 23},
        {"name": "Accessories", "icon": Icons.accessibility_new, "items": 36},
      ]
    },
    {
      "name": "Baby Care",
      "icon": Icons.child_friendly,
      "color": const Color(0xFF00BCD4),
      "subCategories": [
        {"name": "Diapers", "icon": Icons.child_care, "items": 18},
        {"name": "Formula", "icon": Icons.local_drink, "items": 14},
        {"name": "Clothing", "icon": Icons.checkroom, "items": 56},
        {"name": "Toys", "icon": Icons.toys, "items": 73},
        {"name": "Strollers", "icon": Icons.directions_walk, "items": 22},
        {"name": "Safety", "icon": Icons.security, "items": 29},
        {"name": "Bathing", "icon": Icons.bathtub, "items": 25},
      ]
    },
    {
      "name": "Pharmacy",
      "icon": Icons.medical_services,
      "color": const Color(0xFF607D8B),
      "subCategories": [
        {"name": "Vitamins", "icon": Icons.fitness_center, "items": 25},
        {"name": "Pain Relief", "icon": Icons.health_and_safety, "items": 18},
        {"name": "Cold Flu", "icon": Icons.thermostat, "items": 22},
        {"name": "Digestive", "icon": Icons.restaurant, "items": 30},
        {"name": "Skin Care", "icon": Icons.wash, "items": 28},
      ]
    },
    {
      "name": "Fashion",
      "icon": Icons.checkroom,
      "color": const Color(0xFF9C27B0),
      "subCategories": [
        {"name": "Men Wear", "icon": Icons.man, "items": 45},
        {"name": "Women Wear", "icon": Icons.woman, "items": 62},
        {"name": "Footwear", "icon": Icons.sports_soccer, "items": 38},
        {"name": "Accessories", "icon": Icons.accessibility_new, "items": 29},
        {"name": "Kids Wear", "icon": Icons.child_friendly, "items": 41},
      ]
    },
    {
      "name": "Books",
      "icon": Icons.menu_book,
      "color": const Color(0xFF795548),
      "subCategories": [
        {"name": "Fiction", "icon": Icons.auto_stories, "items": 52},
        {"name": "Education", "icon": Icons.school, "items": 67},
        {"name": "Children", "icon": Icons.child_friendly, "items": 33},
        {"name": "Business", "icon": Icons.business, "items": 28},
        {"name": "Self Help", "icon": Icons.psychology, "items": 19},
      ]
    },
    {
      "name": "Sports",
      "icon": Icons.sports_soccer,
      "color": const Color(0xFF00BCD4),
      "subCategories": [
        {"name": "Fitness", "icon": Icons.fitness_center, "items": 35},
        {"name": "Outdoor", "icon": Icons.sports_soccer, "items": 42},
        {"name": "Team Sports", "icon": Icons.groups, "items": 29},
        {"name": "Accessories", "icon": Icons.accessibility_new, "items": 51},
      ]
    },
    {
      "name": "Toys & Games",
      "icon": Icons.toys,
      "color": const Color(0xFFFF5722),
      "subCategories": [
        {"name": "Board Games", "icon": Icons.casino, "items": 24},
        {"name": "Action Figures", "icon": Icons.directions_run, "items": 37},
        {"name": "Puzzles", "icon": Icons.cabin, "items": 19},
        {"name": "Educational", "icon": Icons.school, "items": 44},
      ]
    },
    {
      "name": "Automotive",
      "icon": Icons.directions_car,
      "color": const Color(0xFF607D8B),
      "subCategories": [
        {"name": "Car Care", "icon": Icons.build, "items": 28},
        {"name": "Accessories", "icon": Icons.settings, "items": 33},
        {"name": "Tools", "icon": Icons.build, "items": 41},
        {"name": "Batteries", "icon": Icons.battery_full, "items": 15},
      ]
    },
    {
      "name": "Stationery",
      "icon": Icons.edit,
      "color": const Color(0xFF795548),
      "subCategories": [
        {"name": "Notebooks", "icon": Icons.book, "items": 22},
        {"name": "Pens", "icon": Icons.edit, "items": 35},
        {"name": "Art Supplies", "icon": Icons.palette, "items": 48},
        {"name": "Office", "icon": Icons.work, "items": 27},
      ]
    },
    {
      "name": "Personal Care",
      "icon": Icons.spa,
      "color": const Color(0xFFE91E63),
      "subCategories": [
        {"name": "Oral Care", "icon": Icons.brush, "items": 19},
        {"name": "Deo & Perfume", "icon": Icons.lock_outline, "items": 26},
        {"name": "Sanitary", "icon": Icons.favorite, "items": 16},
        {"name": "Shaving", "icon": Icons.content_cut, "items": 21},
      ]
    },
  ];

  // Expanded Products Data - 15 Categories with 8-12 products each
  final Map<String, List<Map<String, dynamic>>> _productsData = {
    "Groceries": [
      {"name": "Organic Apples", "price": "₹89", "image": "🍎"},
      {"name": "Fresh Milk 1L", "price": "₹65", "image": "🥛"},
      {"name": "Whole Wheat Bread", "price": "₹45", "image": "🍞"},
      {"name": "Chicken Breast", "price": "₹299", "image": "🍗"},
      {"name": "Lays Magic Masala", "price": "₹25", "image": "🍟"},
      {"name": "Amul Butter 100g", "price": "₹75", "image": "🧈"},
      {"name": "Parle-G Biscuits", "price": "₹15", "image": "🍪"},
      {"name": "Fortune Oil 1L", "price": "₹185", "image": "🥄"},
      {"name": "Everest Garam Masala", "price": "₹65", "image": "🌶️"},
      {"name": "Maggi 2 Min Noodles", "price": "₹20", "image": "🍜"},
    ],
    "Electronics": [
      {"name": "iPhone 15 Pro", "price": "₹99,999", "image": "📱"},
      {"name": "MacBook Air M2", "price": "₹89,999", "image": "💻"},
      {"name": "AirPods Pro 2", "price": "₹24,999", "image": "🎧"},
      {"name": "Apple Watch 9", "price": "₹42,999", "image": "⌚"},
      {"name": "Canon EOS Camera", "price": "₹65,999", "image": "📷"},
      {"name": "PS5 Console", "price": "₹54,999", "image": "🎮"},
      {"name": "Fast Charger 65W", "price": "₹1,299", "image": "🔌"},
      {"name": "Smart LED Bulb", "price": "₹899", "image": "💡"},
      {"name": "Samsung Tablet", "price": "₹22,999", "image": "📱"},
      {"name": "Gaming Mouse", "price": "₹2,499", "image": "🖱️"},
    ],
    "Beauty": [
      {"name": "Lakme Face Cream", "price": "₹599", "image": "🧴"},
      {"name": "Maybelline Lipstick", "price": "₹899", "image": "💄"},
      {"name": "Head & Shoulders", "price": "₹399", "image": "🧴"},
      {"name": "Fogg Deo 150ml", "price": "₹299", "image": "🌬️"},
      {"name": "Nail Paint Set", "price": "₹249", "image": "💅"},
      {"name": "Gillette Razor", "price": "₹199", "image": "🪒"},
      {"name": "Nivea Body Lotion", "price": "₹449", "image": "💧"},
      {"name": "Makeup Brushes", "price": "₹799", "image": "🖌️"},
      {"name": "Vitamin C Serum", "price": "₹1,499", "image": "💉"},
      {"name": "Face Wash Gel", "price": "₹299", "image": "🧼"},
    ],
    "Household": [
      {"name": "Vim Liquid 500ml", "price": "₹199", "image": "🧼"},
      {"name": "Non-Stick Tawa", "price": "₹899", "image": "🍳"},
      {"name": "Cotton Bed Sheets", "price": "₹1,999", "image": "🛏️"},
      {"name": "Bath Towel Set", "price": "₹699", "image": "🛁"},
      {"name": "Plastic Storage", "price": "₹399", "image": "📦"},
      {"name": "Surf Excel Powder", "price": "₹299", "image": "🧺"},
      {"name": "Wall Clock Digital", "price": "₹1,299", "image": "🕐"},
      {"name": "Philips LED Bulb", "price": "₹199", "image": "💡"},
      {"name": "Prestige Iron", "price": "₹799", "image": "🔧"},
    ],
    "Pet Care": [
      {"name": "Pedigree Dog Food", "price": "₹799", "image": "🐶"},
      {"name": "Whiskas Cat Food", "price": "₹599", "image": "🐱"},
      {"name": "Chew Toy Rubber", "price": "₹299", "image": "🧸"},
      {"name": "Pet Shampoo", "price": "₹399", "image": "🧴"},
      {"name": "Dog Bed Large", "price": "₹1,999", "image": "🛏️"},
      {"name": "Flea Spray", "price": "₹499", "image": "💊"},
      {"name": "Leather Leash", "price": "₹399", "image": "🔗"},
      {"name": "Cat Litter Sand", "price": "₹699", "image": "🚽"},
    ],
    "Baby Care": [
      {"name": "Pampers Diapers", "price": "₹899", "image": "🧷"},
      {"name": "Nestle Lactogen", "price": "₹599", "image": "🥛"},
      {"name": "Baby Onesie 0-3M", "price": "₹499", "image": "👶"},
      {"name": "Fisher Price Rattle", "price": "₹199", "image": "🔔"},
      {"name": "Stroller Foldable", "price": "₹12,999", "image": "🚶"},
      {"name": "Baby Safety Lock", "price": "₹299", "image": "🔒"},
      {"name": "Johnson Baby Soap", "price": "₹99", "image": "🛁"},
      {"name": "Feeding Bottle Set", "price": "₹699", "image": "🍼"},
    ],
    "Pharmacy": [
      {"name": "Centrum Multivitamin", "price": "₹699", "image": "💊"},
      {"name": "Saridon Pain Relief", "price": "₹29", "image": "💊"},
      {"name": "Vicks Vapourub", "price": "₹99", "image": "🫁"},
      {"name": "Eno Fruit Salt", "price": "₹49", "image": "💨"},
      {"name": "Volini Spray", "price": "₹299", "image": "🩹"},
      {"name": "Burnol Cream", "price": "₹89", "image": "🩹"},
    ],
    "Fashion": [
      {"name": "Levi's Slim Fit Jeans", "price": "₹2,999", "image": "👖"},
      {"name": "Roadster T-Shirt", "price": "₹599", "image": "👕"},
      {"name": "Sparx Sports Shoes", "price": "₹1,499", "image": "👟"},
      {"name": "Watch Titan", "price": "₹3,999", "image": "⌚"},
      {"name": "Sunglasses Rayban", "price": "₹8,999", "image": "🕶️"},
    ],
    "Books": [
      {"name": "Atomic Habits", "price": "₹399", "image": "📖"},
      {"name": "Rich Dad Poor Dad", "price": "₹299", "image": "📚"},
      {"name": "Harry Potter", "price": "₹499", "image": "📖"},
      {"name": "Wings of Fire", "price": "₹199", "image": "📖"},
    ],
    "Sports": [
      {"name": "Yonex Badminton", "price": "₹1,799", "image": "🏸"},
      {"name": "Nike Running Shoes", "price": "₹4,999", "image": "👟"},
      {"name": "Decathlon Yoga Mat", "price": "₹799", "image": "🧘"},
      {"name": "Cosco Football", "price": "₹899", "image": "⚽"},
    ],
    "Toys & Games": [
      {"name": "Monopoly Board Game", "price": "₹1,999", "image": "🎲"},
      {"name": "Lego Building Set", "price": "₹2,499", "image": "🧱"},
      {"name": "Puzzle 1000pc", "price": "₹699", "image": "🧩"},
      {"name": "Barbie Doll Set", "price": "₹1,299", "image": "🎎"},
    ],
    "Automotive": [
      {"name": "Car Shampoo 500ml", "price": "₹299", "image": "🚗"},
      {"name": "Tyre Inflator", "price": "₹1,999", "image": "🎈"},
      {"name": "Car Wiper Blades", "price": "₹599", "image": "🧹"},
      {"name": "Engine Oil 3L", "price": "₹1,299", "image": "🛢️"},
    ],
    "Stationery": [
      {"name": "Classmate Notebook", "price": "₹40", "image": "📓"},
      {"name": "Pilot Pen V7", "price": "₹25", "image": "🖊️"},
      {"name": "Faber Castell Pencils", "price": "₹99", "image": "✏️"},
      {"name": "Art Sketch Book", "price": "₹199", "image": "📄"},
    ],
    "Personal Care": [
      {"name": "Colgate Toothpaste", "price": "₹95", "image": "🪥"},
      {"name": "Axe Deo Spray", "price": "₹199", "image": "🌬️"},
      {"name": "Whisper Sanitary Pad", "price": "₹149", "image": "🩸"},
      {"name": "Gillette Guard Razor", "price": "₹15", "image": "🪒"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Row(
        children: [
          // Sidebar - Fixed width but scrollable
          SizedBox(
            width: 90, // Reduced width to save space
            child: _buildSidebar(),
          ),
          // Vertical Divider for visual separation
          VerticalDivider(width: 1, thickness: 1, color: Colors.grey[200]),
          // Content Area
          Expanded(
            child: _buildContentArea(),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,
      centerTitle: false,
      title: const Text(
        "Categories",
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search, color: Color(0xFFE91E63)),
        ),
      ],
    );
  }

  Widget _buildSidebar() {
    return ListView.builder(
      itemCount: _mainCategories.length,
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemBuilder: (context, index) {
        bool isSelected = _selectedCategoryIndex == index;
        var cat = _mainCategories[index];
        return GestureDetector(
          onTap: () => setState(() {
            _selectedCategoryIndex = index;
            _selectedSubCategoryIndex = 0;
          }),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            decoration: BoxDecoration(
              color: isSelected ? cat["color"].withOpacity(0.1) : Colors.transparent,
              border: Border(
                left: BorderSide(
                  color: isSelected ? cat["color"] : Colors.transparent,
                  width: 4,
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  cat["icon"],
                  color: isSelected ? cat["color"] : Colors.grey[600],
                  size: 24,
                ),
                const SizedBox(height: 6),
                Text(
                  cat["name"],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? Colors.black : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContentArea() {
    final currentCategory = _mainCategories[_selectedCategoryIndex];
    final subCategories = currentCategory["subCategories"] as List;

    return Column(
      children: [
        // Subcategories Chips - Prevents vertical overflow
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: subCategories.length,
            itemBuilder: (context, index) {
              bool isSubSelected = _selectedSubCategoryIndex == index;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(subCategories[index]["name"]),
                  labelStyle: TextStyle(
                    color: isSubSelected ? Colors.white : Colors.black,
                    fontSize: 12,
                  ),
                  selected: isSubSelected,
                  selectedColor: currentCategory["color"],
                  backgroundColor: Colors.grey[100],
                  onSelected: (val) {
                    setState(() => _selectedSubCategoryIndex = index);
                  },
                ),
              );
            },
          ),
        ),
        // GridView wrapped in Expanded to take remaining space
        Expanded(
          child: _buildProductsGrid(currentCategory["name"]),
        ),
      ],
    );
  }

  Widget _buildProductsGrid(String categoryName) {
    final products = _productsData[categoryName] ?? [];
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75, // Adjust this to fix internal card overflow
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return _buildProductCard(product);
      },
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Emoji Container
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Center(
                child: Text(product["image"], style: const TextStyle(fontSize: 40)),
              ),
            ),
          ),
          // Info Container - Use Padding and small text to prevent overflow
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  product["name"],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product["price"],
                      style: const TextStyle(
                        color: Color(0xFFE91E63),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const Icon(Icons.add_circle, color: Colors.green, size: 20),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
