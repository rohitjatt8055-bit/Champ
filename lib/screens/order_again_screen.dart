import 'package:flutter/material.dart';

class OrderAgainScreen extends StatelessWidget {
  const OrderAgainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), 
      appBar: _buildPremiumAppBar(),
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Search Bar (Contextual)
                _buildSearchBar(),

                // 2. Empty State (Only shows if no history exists)
                // _buildPremiumEmptyState(), 

                // 3. RECENT ORDERS / FREQUENTLY ORDERED
                _buildSectionHeader("Frequently Ordered", true),
                _buildHorizontalFrequentlyOrdered(),

                const SizedBox(height: 10),
                const Divider(color: Colors.white10, thickness: 8),

                // 4. BRAND STORES
                _buildSectionHeader("Shop by Brand", false),
                _buildBrandStoresHorizontal(),

                // 5. SEASONAL BANNER
                _buildSeasonalBestBanner(),

                // 6. BESTSELLERS GRID
                _buildSectionHeader("Bestsellers for you", true),
                _buildPremiumProductGrid(),

                // 7. WATERMARK
                _buildPremiumBrandWatermark(),

                const SizedBox(height: 120),
              ],
            ),
          ),
          // Floating Cart Summary could go here
        ],
      ),
     
    );
  }

  PreferredSizeWidget _buildPremiumAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF161B22),
      elevation: 0,
      titleSpacing: 0,
      leading: const Icon(Icons.location_on, color: Color(0xFFF7D046), size: 28),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Delivery in 12 mins",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16),
          ),
          Text(
            "Home - H-12, Sector 63, Noida...",
            style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12),
          ),
        ],
      ),
      actions: [
        const CircleAvatar(
          backgroundColor: Colors.white10,
          child: Icon(Icons.person_outline, color: Colors.white),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 50,
        decoration: BoxDecoration(
          color: const Color(0xFF21262D),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: Color(0xFFF7D046)),
            const SizedBox(width: 12),
            Text("Search \"milk\"", style: TextStyle(color: Colors.grey[500], fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool showSeeAll) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white),
          ),
          if (showSeeAll)
            const Text("see all", style: TextStyle(color: Color(0xFFF7D046), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildHorizontalFrequentlyOrdered() {
    return SizedBox(
      height: 230,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, i) => Container(
          width: 150,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          child: _buildProductCard("Item $i", "500g", "45", "60", "20% OFF"),
        ),
      ),
    );
  }

  Widget _buildPremiumProductGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 6,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.58, // Adjusted for longer vertical cards
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (context, i) => _buildProductCard("Bestseller $i", "1 kg", "99", "120", "15% OFF"),
      ),
    );
  }

  Widget _buildProductCard(String name, String weight, String price, String mrp, String discount) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.03),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: const Center(child: Text("📦", style: TextStyle(fontSize: 40))),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: const BoxDecoration(
                      color: Color(0xFF2563EB),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(12), bottomRight: Radius.circular(8)),
                    ),
                    child: const Text("OFFER", style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFF10B981)),
                    ),
                    child: const Text("ADD", style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, maxLines: 2, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(height: 2),
                Text(weight, style: const TextStyle(color: Colors.white54, fontSize: 11)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text("₹$price", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(width: 4),
                    Text("₹$mrp", style: const TextStyle(color: Colors.white38, fontSize: 10, decoration: TextDecoration.lineThrough)),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBrandStoresHorizontal() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: 8,
        itemBuilder: (context, i) => Column(
          children: [
            Container(
              margin: const EdgeInsets.only(right: 16),
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                color: const Color(0xFF21262D),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white10),
              ),
              child: const Icon(Icons.storefront, color: Colors.white70),
            ),
            const SizedBox(height: 8),
            const Text("Brand", style: TextStyle(color: Colors.white70, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildSeasonalBestBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF7D046), Color(0xFFFACC15)]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("SEASON'S BEST", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Text("Fresh Kinnow", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
              Text("Up to 20% OFF", style: TextStyle(fontSize: 14)),
            ],
          ),
          const Spacer(),
          const Text("🍊", style: TextStyle(fontSize: 40)),
        ],
      ),
    );
  }

  Widget _buildPremiumBrandWatermark() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Opacity(
          opacity: 0.1,
          child: Column(
            children: [
              const Text("blinkit", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
              Text("India's last-minute app", style: TextStyle(color: Colors.white, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }



  Widget _navItem(IconData icon, String label, bool active) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: active ? const Color(0xFFF7D046) : Colors.white54),
        Text(label, style: TextStyle(color: active ? Colors.white : Colors.white54, fontSize: 12)),
      ],
    );
  }
}