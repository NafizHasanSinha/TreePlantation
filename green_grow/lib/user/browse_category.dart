import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BrowseCategoryScreen extends StatelessWidget {
  const BrowseCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Colors from image_2195c2.png
    const Color primaryGreen = Color(0xFF00A844);
    const Color cardBg = Colors.white;
    const Color iconBoxBg = Color(
      0xFFE8F5E9,
    ); // Light green background for icons
    const Color scaffoldBg = Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Column(
        children: [
          // --- Custom Green Header ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 60,
              bottom: 30,
              left: 20,
              right: 20,
            ),
            decoration: const BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const CircleAvatar(
                        backgroundColor: Colors.white24,
                        child: Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Text(
                      "Browse by Category",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 60, top: 5),
                  child: Text(
                    "Explore different plant types",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),

          // --- 2-Column Grid of Categories ---
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(20),
              crossAxisCount: 2, // image_2195c2.png onujayi 2-column
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 0.85, // Card er height balance korar jonno
              children: [
                _buildCategoryCard(
                  icon: Icons.local_florist_outlined,
                  title: "Flowering Plants",
                  subtitle: "Rose, Hibiscus,\nMarigold, Jasmine",
                  iconBoxBg: iconBoxBg,
                ),
                _buildCategoryCard(
                  icon: Icons.apple_outlined,
                  title: "Fruit Trees",
                  subtitle: "Mango, Jackfruit, Litchi,\nGuava",
                  iconBoxBg: iconBoxBg,
                ),
                _buildCategoryCard(
                  icon: Icons.grass_outlined,
                  title: "Vegetables & Crops",
                  subtitle: "Rice, Tomato, Eggplant,\nChili",
                  iconBoxBg: iconBoxBg,
                ),
                _buildCategoryCard(
                  icon: Icons.eco_outlined,
                  title: "Herbs & Medicinal Plants",
                  subtitle: "Tulsi, Neem, Aloe Vera",
                  iconBoxBg: iconBoxBg,
                ),
                _buildCategoryCard(
                  icon: Icons.park_outlined,
                  title: "Trees",
                  subtitle: "Forest, Shade & Fruit\nTrees",
                  iconBoxBg: iconBoxBg,
                ),
                _buildCategoryCard(
                  icon: Icons.wb_sunny_outlined,
                  title: "Shrubs",
                  subtitle: "Decorative & Bush\nPlants",
                  iconBoxBg: iconBoxBg,
                ),
                _buildCategoryCard(
                  icon: Icons.eco_outlined,
                  title: "Ground Plants",
                  subtitle: "Pumpkin, Gourd\nVarieties",
                  iconBoxBg: iconBoxBg,
                ),
                _buildCategoryCard(
                  icon: Icons.psychology_alt_outlined, // Cactus icon er moto
                  title: "Cacti & Succulents",
                  subtitle: "Indoor & Low-Water\nPlants",
                  iconBoxBg: iconBoxBg,
                ),
                _buildCategoryCard(
                  icon: Icons.eco_outlined, 
                  title: "Edible Plants", 
                  subtitle: "Explore plants in this category", 
                  iconBoxBg: iconBoxBg,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget: Category Card ---
  Widget _buildCategoryCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconBoxBg,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon Container
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBoxBg,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: const Color(0xFF00A844), size: 30),
          ),
          const SizedBox(height: 12),
          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF002B49),
              ),
            ),
          ),
          const SizedBox(height: 4),
          // Subtitle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
