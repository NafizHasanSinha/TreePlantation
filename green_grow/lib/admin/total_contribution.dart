import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TotalContributionScreen extends StatelessWidget {
  const TotalContributionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00A844);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          // --- Custom Header ---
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
                      "Total Contribution",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      "User plantation summary",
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
                // --- Top Summary Cards ---
                Row(
                  children: [
                    _buildSummaryCard(
                      "190",
                      "Total Trees",
                      Icons.park_outlined,
                    ),
                    const SizedBox(width: 15),
                    _buildSummaryCard(
                      "6",
                      "Contributors",
                      Icons.person_outline,
                      iconBg: const Color(0xFFE0E7FF),
                      iconColor: Colors.blue,
                    ),
                  ],
                ),

                const SizedBox(height: 25),
                Text(
                  "Top Contributors",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 15),

                // --- Contributors List ---
                _buildContributorCard(
                  "Sarah Johnson",
                  "sarah.j@university.edu",
                  "45",
                  "42",
                  "3",
                  isBadge: true,
                ),
                _buildContributorCard(
                  "Michael Chen",
                  "michael.c@university.edu",
                  "38",
                  "35",
                  "3",
                  isBadge: true,
                ),
                _buildContributorCard(
                  "Emily Davis",
                  "emily.d@university.edu",
                  "32",
                  "30",
                  "2",
                  isBadge: true,
                ),
                _buildContributorCard(
                  "James Wilson",
                  "james.w@university.edu",
                  "28",
                  "26",
                  "2",
                  rank: "#4",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper for Top Two Small Cards
  Widget _buildSummaryCard(
    String value,
    String label,
    IconData icon, {
    Color? iconBg,
    Color? iconColor,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconBg ?? const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: iconColor ?? const Color(0xFF00A844),
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper for Contributor List Cards
  Widget _buildContributorCard(
    String name,
    String email,
    String total,
    String verified,
    String pending, {
    bool isBadge = false,
    String? rank,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF00A844),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: rank != null
                      ? Text(
                          rank,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : const Icon(
                          Icons.workspace_premium,
                          color: Colors.white,
                        ),
                ),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    email,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatBox(
                total,
                "Total",
                const Color(0xFFE8F5E9),
                const Color(0xFF00A844),
              ),
              _buildStatBox(
                verified,
                "Verified",
                const Color(0xFFEEF2FF),
                const Color(0xFF4F46E5),
              ),
              _buildStatBox(
                pending,
                "Pending",
                const Color(0xFFFFFBEB),
                const Color(0xFFB45309),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String value, String label, Color bg, Color textCol) {
    return Container(
      width: 75,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: textCol,
              fontSize: 16,
            ),
          ),
          Text(label, style: TextStyle(color: textCol, fontSize: 10)),
        ],
      ),
    );
  }
}
