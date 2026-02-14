import 'package:flutter/material.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. STICKY BRANDED HEADER
          SliverToBoxAdapter(child: _buildShopUsHeader(context)),

          // 2. LOCATION & STORE INFO
          SliverToBoxAdapter(child: _buildStoresNearYou()),

          // 3. MAIN CATEGORY GRID
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: _buildCategoryGrid(),
          ),

          // 4. BIG PROMO BANNERS
          SliverToBoxAdapter(child: _buildBigBrandBanners()),

          // 5. 🔥 25+ CURATED GROCERY SECTIONS
          _buildSliverSection("Frequently Ordered", ["Amul Butter", "Lays Magic", "Maggi 2-Min", "Coca Cola", "Bread"]),
          _buildSliverSection("🥬 Fresh Vegetables", ["Potato", "Onion Red", "Tomato", "Carrot", "Spinach"]),
          _buildSliverSection("🍎 Seasonal Fruits", ["Apple Royal", "Banana", "Pomegranate", "Papaya", "Grapes"]),
          _buildSliverSection("🥛 Milk & Dairy", ["Amul Gold", "Mother Dairy", "Paneer", "Curd Pack", "Cheese"]),
          _buildSliverSection("🍳 Eggs & Meat", ["Brown Eggs", "Chicken Breast", "Mutton", "Fish Fillet", "White Eggs"]),
          _buildSliverSection("🍟 Munchies & Chips", ["Kurkure", "Bingo", "Pringles", "Doritos", "Aloo Bhujia"]),
          _buildSliverSection("🥤 Cold Drinks", ["Pepsi", "Thums Up", "Sprite", "Red Bull", "Monster"]),
          _buildSliverSection("🍞 Bakery & Biscuits", ["Parle-G", "Good Day", "Brown Bread", "Rusk", "Cookies"]),
          _buildSliverSection("🧼 Cleaning Essentials", ["Vim", "Surf Excel", "Lizol", "Colin", "Harpic"]),
          _buildSliverSection("🧴 Personal Care", ["Dove Soap", "Colgate", "Nivea", "Shampoo", "Face Wash"]),
          _buildSliverSection("🍼 Baby Care", ["Diapers", "Baby Wipes", "Cerelac", "Baby Lotion", "Johnson Soap"]),
          _buildSliverSection("💊 Pharmacy & Wellness", ["Dettol", "Vicks", "ORS", "Masks", "Sanitizer"]),
          _buildSliverSection("🍚 Rice & Atta", ["Basmati Rice", "Aashirvaad Atta", "Dal Tadka", "Poha", "Maida"]),
          _buildSliverSection("🌶️ Spices & Oil", ["Fortune Oil", "Ghee", "Turmeric", "Cumin", "Salt"]),
          _buildSliverSection("☕ Tea & Coffee", ["Tata Tea", "Nescafe", "Bru", "Red Label", "Green Tea"]),
          _buildSliverSection("🥫 Breakfast Mixes", ["Kellogg's", "Oats", "Muesli", "Honey", "Peanut Butter"]),
          _buildSliverSection("🍫 Chocolates & Sweets", ["Dairy Milk", "KitKat", "Snickers", "Gulab Jamun", "Soan Papdi"]),
          _buildSliverSection("📦 Frozen Foods", ["McCain Fries", "Frozen Peas", "Salami", "Veg Burger Patty", "Ice Cream"]),
          _buildSliverSection("🐶 Pet Care", ["Pedigree", "Whiskas", "Pet Shampoo", "Dog Treats", "Cat Litter"]),
          _buildSliverSection("🏠 Household Needs", ["Bulbs", "Batteries", "Garbage Bags", "Foil", "Tissues"]),
          _buildSliverSection("💄 Beauty & Makeup", ["Lipstick", "Kajal", "Nail Polish", "Compact", "Mascara"]),
          _buildSliverSection("🔌 Electronics", ["Charging Cable", "Earphones", "Power Bank", "Adapter", "OTG"]),
          _buildSliverSection("🧸 Toys & Games", ["Hot Wheels", "Uno", "Soft Toy", "Puzzle", "Board Games"]),
          _buildSliverSection("👔 Laundry", ["Comfort", "Ariel", "Tide", "Stain Remover", "Fabric Whitener"]),
          _buildSliverSection("🚿 Bath & Body", ["Shower Gel", "Loofah", "Body Butter", "Hand Wash", "Talcum"]),

          // BOTTOM SPACING
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  // 1. HEADER
  Widget _buildShopUsHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
      color: const Color(0xFFF7D046),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("ShopUs in 12 minutes", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
                    Text("Home - Sahāranpur, UP ▾", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen())),
                child: const CircleAvatar(backgroundColor: Colors.black, child: Icon(Icons.person_outline, color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search "milk", "bread" or "chips"',
              prefixIcon: const Icon(Icons.search, color: Colors.black),
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
          ),
        ],
      ),
    );
  }

  // 2. STORE INFO
  Widget _buildStoresNearYou() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          const CircleAvatar(backgroundColor: Color(0xFFE8F5E9), child: Icon(Icons.storefront, color: Color(0xFF0C831F))),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Big Bazaar Saharanpur", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("8-12 mins delivery", style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    );
  }

  // 3. CATEGORY GRID
  Widget _buildCategoryGrid() {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.85,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, i) => Column(
          children: [
            Expanded(child: Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: const Center(child: Text("📦", style: TextStyle(fontSize: 24))))),
            const SizedBox(height: 4),
            const Text("Category", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
        childCount: 8,
      ),
    );
  }

  // 4. BANNERS
  Widget _buildBigBrandBanners() {
    return SizedBox(
      height: 150,
      child: PageView.builder(
        itemCount: 3,
        itemBuilder: (context, i) => Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: Colors.green),
          child: const Center(child: Text("BIG PROMO BANNER", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        ),
      ),
    );
  }

  // 5. THE SECTION BUILDER
  Widget _buildSliverSection(String title, List<String> items) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                const Text("see all →", style: TextStyle(color: Color(0xFF0C831F), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16),
              itemCount: items.length,
              itemBuilder: (context, i) => _productCard(items[i]),
            ),
          ),
        ],
      ),
    );
  }

  // 8. PRODUCT CARD
  Widget _productCard(String name) {
    return Container(
      width: 145,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.black12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 100, width: double.infinity, color: const Color(0xFFF8F9FA), child: const Center(child: Text("📦", style: TextStyle(fontSize: 30)))),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("12 MINS", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Color(0xFF0C831F))),
                const SizedBox(height: 4),
                Text(name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("₹45", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: const Color(0xFFF0FFF4), border: Border.all(color: const Color(0xFF0C831F)), borderRadius: BorderRadius.circular(6)),
                      child: const Text("ADD", style: TextStyle(color: Color(0xFF0C831F), fontWeight: FontWeight.bold, fontSize: 10)),
                    ),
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