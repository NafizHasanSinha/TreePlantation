import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OverallStatisticsScreen extends StatelessWidget {
  const OverallStatisticsScreen({super.key});

  // Defining theme colors for consistency across the app
  static const Color primaryGreen = Color(0xFF00A844);
  static const Color scaffoldBg = Color(0xFFF8F9FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Column(
        children: [
          // --- 1. Custom Header Section ---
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
                      "Overall Statistics",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      "System-wide analytics",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // --- Main Content Section ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // --- 2. System Overview (Grid Layout) ---
                _buildSectionTitle("System Overview"),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: _cardDecoration(),
                  child: GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1.4,
                    children: [
                      _buildStatGridItem(
                        Icons.people_outline,
                        "Total Users",
                        "156",
                        const Color(0xFFEBF2FF),
                        const Color(0xFF3B82F6),
                      ),
                      _buildStatGridItem(
                        Icons.park_outlined,
                        "Plantations",
                        "1247",
                        const Color(0xFFE8F5E9),
                        primaryGreen,
                      ),
                      _buildStatGridItem(
                        Icons.bolt_outlined,
                        "Active Today",
                        "42",
                        const Color(0xFFE0F7FA),
                        const Color(0xFF00ACC1),
                      ),
                      _buildStatGridItem(
                        Icons.trending_up_outlined,
                        "New This Week",
                        "15",
                        const Color(0xFFF3E5F5),
                        const Color(0xFF9C27B0),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // --- 3. Verification Statistics (List Style) ---
                _buildSectionTitle("Verification Statistics"),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: _cardDecoration(),
                  child: Column(
                    children: [
                      _buildWideStatRow(
                        "Verified Plantations",
                        "1092",
                        const Color(0xFFE8F5E9),
                        primaryGreen,
                      ),
                      const SizedBox(height: 12),
                      _buildWideStatRow(
                        "Pending Verifications",
                        "23",
                        const Color(0xFFFFFDE7),
                        const Color(0xFFFBC02D),
                      ),
                      const SizedBox(height: 12),
                      _buildWideStatRow(
                        "Rejected Submissions",
                        "132",
                        const Color(0xFFFFEBEE),
                        const Color(0xFFE53935),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // --- 4. User Engagement Section (Based on image) ---
                _buildSectionTitle("User Engagement"),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: _cardDecoration(),
                  child: Column(
                    children: [
                      _buildEngagementRow("Daily Active Users", "42"),
                      _buildEngagementRow("Weekly Active Users", "89"),
                      _buildEngagementRow("Monthly Active Users", "134"),
                      _buildEngagementRow("Avg. Session Time", "12 min"),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // --- 5. Monthly Plantation Trend (Custom Chart) ---
                _buildSectionTitle("Monthly Plantation Trend"),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: _cardDecoration(),
                  child: Column(
                    children: [
                      _buildTrendBar("Jul", 85, 300),
                      _buildTrendBar("Aug", 112, 300),
                      _buildTrendBar("Sep", 145, 300),
                      _buildTrendBar("Oct", 178, 300),
                      _buildTrendBar("Nov", 203, 300),
                      _buildTrendBar("Dec", 234, 300),
                      _buildTrendBar("Jan", 290, 300),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // --- 6. Growth Metrics Section ---
                _buildSectionTitle("Growth Metrics"),
                Row(
                  children: [
                    Expanded(child: _buildGrowthMetricCard("+8.5%", "Weekly")),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildGrowthMetricCard("+24.3%", "Monthly"),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildGrowthMetricCard("+67.8%", "Quarterly"),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget: Section Title ---
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 5),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF1F2937),
        ),
      ),
    );
  }

  // --- Helper Widget: Card Decoration ---
  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  // --- Helper Widget: Grid Stat Item (System Overview) ---
  Widget _buildStatGridItem(
    IconData icon,
    String label,
    String value,
    Color bgColor,
    Color textColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: textColor),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: textColor.withValues(alpha: 0.7),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget: Wide Data Row (Verification Statistics) ---
  Widget _buildWideStatRow(
    String label,
    String value,
    Color bgColor,
    Color textColor,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: textColor.withValues(alpha: 0.8),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget: Engagement Row (User Engagement) ---
  Widget _buildEngagementRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      decoration: BoxDecoration(
        color: scaffoldBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF4B5563),
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget: Custom Progress Bar (Plantation Trend) ---
  Widget _buildTrendBar(String month, int value, int maxValue) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              month,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 26,
              decoration: BoxDecoration(
                color: scaffoldBg,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Stack(
                children: [
                  FractionallySizedBox(
                    widthFactor: (value / maxValue).clamp(0.1, 1.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: primaryGreen,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 10),
                      child: Text(
                        "$value",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget: Growth Summary Card ---
  Widget _buildGrowthMetricCard(String percentage, String period) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            percentage,
            style: const TextStyle(
              color: primaryGreen,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            period,
            style: const TextStyle(color: Colors.grey, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
