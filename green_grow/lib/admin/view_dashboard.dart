import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ViewDashboardScreen extends StatelessWidget {
  const ViewDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00A844);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          // --- Custom Header (Matching UI) ---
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
                      "View Dashboard",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      "Environmental impact metrics",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // --- Top Metric Grid ---
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.1,
                  children: [
                    _buildMetricCard(
                      "190",
                      "Total Trees",
                      Icons.park_outlined,
                      const Color(0xFFE8F5E9),
                      primaryGreen,
                    ),
                    _buildMetricCard(
                      "6",
                      "Contributors",
                      Icons.group_outlined,
                      const Color(0xFFE0F2FE),
                      Colors.blue,
                    ),
                    _buildMetricCard(
                      "85%",
                      "Success Rate",
                      Icons.trending_up,
                      const Color(0xFFFEF3C7),
                      Colors.orange,
                    ),
                    _buildMetricCard(
                      "12",
                      "Regions",
                      Icons.map_outlined,
                      const Color(0xFFF3E5F5),
                      Colors.purple,
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // --- Environmental Impact Section (Matching image_9f899e.png) ---
                Text(
                  "Environmental Impact",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 15),

                _buildImpactCard(
                  "CO2 Sequestration",
                  "4,180 kg/year",
                  "Estimated carbon dioxide absorbed by all verified trees.",
                  Icons.cloud_outlined,
                  const Color(0xFFE0F2FE),
                  Colors.blue,
                ),

                _buildImpactCard(
                  "Oxygen Production",
                  "18,620 kg/year",
                  "Estimated oxygen released into the atmosphere.",
                  Icons.air,
                  const Color(0xFFF0FDF4),
                  primaryGreen,
                ),

                _buildImpactCard(
                  "Area Covered",
                  "1,250 sq. meters",
                  "Total estimated canopy area from verified plantations.",
                  Icons.straighten,
                  const Color(0xFFFFF7ED),
                  Colors.deepOrange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper for Top Metric Cards
  Widget _buildMetricCard(
    String value,
    String label,
    IconData icon,
    Color bg,
    Color iconCol,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconCol, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  // Helper for Impact List Cards (Matching image_9f899e.png)
  Widget _buildImpactCard(
    String title,
    String value,
    String desc,
    IconData icon,
    Color bg,
    Color iconCol,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: iconCol, size: 28),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      value,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: iconCol,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  desc,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
