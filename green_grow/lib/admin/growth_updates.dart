import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GrowthUpdatesScreen extends StatelessWidget {
  const GrowthUpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00A844); 

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          // --- Custom Header (Exact UI Matching) ---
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
                      "Growth Updates",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      "User submitted growth records",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // --- Updates List Section ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Mango Tree Update
                _buildGrowthCard(
                  title: "Mango Tree",
                  userName: "Sarah Johnson",
                  date: "2025-01-10",
                  height: "45 cm",
                  notes: "Healthy growth observed. New leaves sprouting.",
                ),
                // Rose Bush Update
                _buildGrowthCard(
                  title: "Rose Bush",
                  userName: "Michael Chen",
                  date: "2025-01-09",
                  height: "30 cm",
                  notes: "Buds are starting to appear. Soil moisture is good.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget to Build Growth Update Card ---
  Widget _buildGrowthCard({
    required String title,
    required String userName,
    required String date,
    required String height,
    required String notes,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Placeholder Box (Exact Light Green Tint)
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9), // Light green placeholder
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.image_outlined,
              size: 50,
              color: Color(0xFFA5D6A7),
            ),
          ),
          const SizedBox(height: 15),

          // Title
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF002B49),
            ),
          ),
          const SizedBox(height: 10),

          // Info Rows with Icons
          _buildInfoRow(Icons.person_outline, userName),
          const SizedBox(height: 6),
          _buildInfoRow(Icons.calendar_today_outlined, date),
          const SizedBox(height: 10),

          // Height Section
          Row(
            children: [
              const Text(
                "Height: ",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00A844),
                ),
              ),
              Text(height, style: const TextStyle(color: Colors.black87)),
            ],
          ),
          const SizedBox(height: 15),

          // Notes Section Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(
                      Icons.description_outlined,
                      size: 16,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Notes:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  notes,
                  style: const TextStyle(
                    color: Colors.black54,
                    height: 1.4,
                    fontSize: 13,
                  ),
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
        Text(text, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}
