import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LightMeterScreen extends StatelessWidget {
  const LightMeterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Design consistency maintain korar jonno exact colors
    const Color primaryGreen = Color(0xFF00A844);
    const Color lightGreenBg = Color(0xFFE8F5E9);
    const Color titleBlue = Color(0xFF002B49);
    const Color bodyGrey = Color(0xFF616161);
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
                        "Light Meter",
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
                      "Measure light intensity for your plants",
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
                  // --- Current Light Intensity Card ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.wb_sunny,
                          color: Colors.orange,
                          size: 50,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "Direct Sunlight",
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: titleBlue,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Intensity: 10,000+ LUX",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: primaryGreen,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          "Perfect for sun-loving plants like Mango, Cacti, and Succulents.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: bodyGrey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- Light Guidelines Section ---
                  _buildLightInfoCard(
                    title: "Full Sun",
                    description:
                        "At least 6 hours of direct sunlight. Best for fruit-bearing trees.",
                    icon: Icons.brightness_high,
                    iconColor: primaryGreen,
                  ),

                  const SizedBox(height: 15),

                  _buildLightInfoCard(
                    title: "Partial Shade",
                    description:
                        "3-6 hours of sunlight. Ideal for plants that prefer cooler morning sun.",
                    icon: Icons.brightness_medium,
                    iconColor: primaryGreen,
                  ),

                  const SizedBox(height: 15),

                  _buildLightInfoCard(
                    title: "Low Light / Indoor",
                    description:
                        "Far from windows. Suitable for Snake plants or ZZ plants.",
                    icon: Icons.brightness_low,
                    iconColor: primaryGreen,
                  ),

                  const SizedBox(height: 15),

                  // --- Pro Tips Section (Same design as image) ---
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
                        _buildTipBullet(
                          "Avoid measuring light during cloudy weather",
                        ),
                        _buildTipBullet(
                          "Clean your phone camera lens for accuracy",
                        ),
                        _buildTipBullet(
                          "Rotate your plant weekly for even light exposure",
                        ),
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

  // --- Helper Widget for Info Cards ---
  Widget _buildLightInfoCard({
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
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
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

  // --- Helper Widget for Pro Tip Bullets ---
  Widget _buildTipBullet(String tip) {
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
