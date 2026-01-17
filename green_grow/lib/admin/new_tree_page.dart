import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NewTreePage extends StatelessWidget {
  const NewTreePage({super.key});

  @override
  Widget build(BuildContext context) {
    // UI-er exact primary green color
    const Color primaryGreen = Color(0xFF00A844);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          // --- Custom Header Section ---
          Container(
            padding: const EdgeInsets.only(
              top: 60,
              bottom: 25,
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
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const CircleAvatar(
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.arrow_back, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "New Tree",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      "Recently added plantations",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // --- Tree List Section ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildTreeCard(
                  treeName: "Mango Tree",
                  scientificName: "Mangifera indica",
                  userName: "Sarah Johnson",
                  location: "Campus Garden, Block A",
                  date: "2025-01-08",
                  count: "1",
                ),
                _buildTreeCard(
                  treeName: "Rose Bush",
                  scientificName: "Rosa chinensis",
                  userName: "Michael Chen",
                  location: "Botanical Area, Zone 3",
                  date: "2025-01-09",
                  count: "3",
                ),
                _buildTreeCard(
                  treeName: "Oak Tree",
                  scientificName: "Quercus robur",
                  userName: "Emily Davis",
                  location: "Main Entrance",
                  date: "2025-01-10",
                  count: "2",
                ),
                _buildTreeCard(
                  treeName: "Tulsi Plant",
                  scientificName: "Ocimum tenuiflorum",
                  userName: "James Wilson",
                  location: "Herbal Garden",
                  date: "2025-01-10",
                  count: "5",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget for Tree Card ---
  Widget _buildTreeCard({
    required String treeName,
    required String scientificName,
    required String userName,
    required String location,
    required String date,
    required String count,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Icon Box
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9), // Light green background
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.park_outlined,
              color: Color(0xFF00A844),
              size: 30,
            ),
          ),
          const SizedBox(width: 15),

          // Middle Info Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  treeName,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF002B49),
                  ),
                ),
                Text(
                  scientificName,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                _buildInfoRow(Icons.person_outline, userName),
                const SizedBox(height: 6),
                _buildInfoRow(Icons.location_on_outlined, location),
                const SizedBox(height: 6),
                _buildInfoRow(Icons.calendar_today_outlined, date),
              ],
            ),
          ),

          // Right Count Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  count,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00A844),
                  ),
                ),
                const Text(
                  "planted",
                  style: TextStyle(fontSize: 10, color: Color(0xFF00A844)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF00A844)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.grey, fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
