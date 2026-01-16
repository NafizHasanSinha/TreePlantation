import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CareGuidelineScreen extends StatelessWidget {
  const CareGuidelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Defined colors
    const Color primaryGreen = Color(0xFF00A844);
    const Color scaffoldBg = Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Header Section ---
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
                        "Care Guideline",
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 60, top: 5),
                    child: Text(
                      "Learn how to care for your tree",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // --- Mango Tree Info ---
                  _buildInfoCard(
                    title: "Mango Tree",
                    subtitle: "Mangifera indica",
                    icon: Icons.park,
                    iconColor: primaryGreen,
                    bgColor: Colors.white,
                  ),

                  const SizedBox(height: 15),

                  // --- Soil Type ---
                  _buildDetailedCard(
                    title: "Soil Type",
                    description:
                        "Well-drained, loamy soil with pH 5.5-7.5. Rich in organic matter for optimal growth.",
                    icon: Icons.eco_outlined,
                    iconColor: primaryGreen,
                  ),

                  const SizedBox(height: 15),

                  // --- Suitable Weather ---
                  _buildDetailedCard(
                    title: "Suitable Weather / Season",
                    description:
                        "Thrives in tropical and subtropical climates. Best planted during monsoon season (June-August).",
                    icon: Icons.wb_sunny_outlined,
                    iconColor: primaryGreen,
                  ),

                  const SizedBox(height: 15),

                  // --- Best Location ---
                  _buildDetailedCard(
                    title: "Best Location",
                    description:
                        "Plant in open field or garden with full sunlight. Minimum 6-8 hours of direct sunlight daily.",
                    icon: Icons.location_on_outlined,
                    iconColor: primaryGreen,
                  ),

                  const SizedBox(height: 15),

                  // --- Watering Instructions ---
                  _buildDetailedCard(
                    title: "Watering Instructions",
                    description:
                        "Water deeply 2-3 times per week. Increase frequency during hot, dry periods. Avoid waterlogging.",
                    icon: Icons.water_drop_outlined,
                    iconColor: primaryGreen,
                  ),

                  const SizedBox(height: 15),

                  // --- Fertilizer Instructions ---
                  _buildDetailedCard(
                    title: "Fertilizer Instructions",
                    description:
                        "Apply organic compost every 3 months. Use NPK (10:10:10) fertilizer during growing season.",
                    icon: Icons.grass_outlined, // FIXED: Lowercase 'g'
                    iconColor: primaryGreen,
                  ),

                  const SizedBox(height: 15),

                  // --- Pro Tips Section ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1FFF3),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFC8E6C9)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text("💡", style: TextStyle(fontSize: 20)),
                            const SizedBox(width: 10),
                            Text(
                              "Pro Tips",
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1B5E20),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        _buildTipItem(
                          "Mulch around the base to retain moisture",
                        ),
                        _buildTipItem(
                          "Prune dead or diseased branches regularly",
                        ),
                        _buildTipItem("Monitor for pests and diseases monthly"),
                        _buildTipItem("Protect young trees from strong winds"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets remain the same but using withValues for shadows ---

  Widget _buildInfoCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: iconColor, size: 30),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF002B49),
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedCard({
    required String title,
    required String description,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF002B49),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: const Color(0xFF616161),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "• ",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          Expanded(
            child: Text(
              tip,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: const Color(0xFF2E7D32),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
