import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00A844);
    const Color titleBlue = Color(0xFF002B49);
    const Color scaffoldBg = Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Column(
        children: [
          // --- Custom Header (Matching image_123310.png style) ---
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
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "Leaderboard",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Apnar Nijer Rank (My Rank Section)
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 35,
                          color: primaryGreen,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "You (Memman)",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const Text(
                              "Rank: #04",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          const Icon(Icons.park, color: Colors.white, size: 20),
                          Text(
                            "12 Trees",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // --- User Comparison List (The "Infinity" Users List) ---
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    "Top Planters",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: titleBlue,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: 20, // Ekhane user list dynamic hobe
                      itemBuilder: (context, index) {
                        // Demo data for other users
                        int rank = index + 1;
                        return _buildUserRankTile(
                          rank: rank,
                          name: "User Name $rank",
                          treeCount: (30 - index), // Just example numbers
                          isMe: rank == 4, // 4 number rank-e nijeke dekhachchi
                          primaryGreen: primaryGreen,
                        );
                      },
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

  // --- Helper: Rank Tile (Matching image_123310 and image_123371 style) ---
  Widget _buildUserRankTile({
    required int rank,
    required String name,
    required int treeCount,
    required bool isMe,
    required Color primaryGreen,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isMe
            ? const Color(0xFFE8F5E9)
            : Colors.white, // Nijer row-ti highlight hobe
        borderRadius: BorderRadius.circular(15),
        border: isMe ? Border.all(color: primaryGreen, width: 1) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Rank Number or Icon for Top 3
          Container(
            width: 35,
            alignment: Alignment.center,
            child: Text(
              "#$rank",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: rank <= 3 ? Colors.orange : Colors.grey,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // User Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey.shade200,
            child: const Icon(Icons.person, size: 20, color: Colors.grey),
          ),
          const SizedBox(width: 15),
          // User Name
          Expanded(
            child: Text(
              name + (isMe ? " (Me)" : ""),
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: isMe ? FontWeight.bold : FontWeight.w500,
                color: const Color(0xFF002B49),
              ),
            ),
          ),
          // Tree Count
          Row(
            children: [
              const Icon(Icons.park, color: Colors.green, size: 18),
              const SizedBox(width: 5),
              Text(
                "$treeCount",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
