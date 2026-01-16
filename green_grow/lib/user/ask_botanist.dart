import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AskBotanistScreen extends StatefulWidget {
  const AskBotanistScreen({super.key});

  @override
  State<AskBotanistScreen> createState() => _AskBotanistScreenState();
}

class _AskBotanistScreenState extends State<AskBotanistScreen> {
  // Logic: Kon item-ti verify kora hoche seta track korar jonno
  int? expandedIndex;

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00A844);
    const Color titleBlue = Color(0xFF002B49);
    const Color bgGrey = Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: bgGrey,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Green Header Section ---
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
                      // --- Back Button Fix (Clickable) ---
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const CircleAvatar(
                          backgroundColor: Colors.white24,
                          child: Icon(Icons.arrow_back, color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Text(
                        "Ask Botanist",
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
                      "Admin verification panel",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Stats Section (Pending, Verified, Rejected) ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatCard("3", "Pending", primaryGreen),
                      _buildStatCard("12", "Verified", primaryGreen),
                      _buildStatCard("2", "Rejected", Colors.red),
                    ],
                  ),

                  const SizedBox(height: 25),
                  Text(
                    "Pending Requests",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: titleBlue,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // --- Dynamic Request List ---
                  _buildRequestCard(
                    index: 0,
                    treeName: "Mango Tree",
                    userName: "John Smith",
                    date: "Jan 12, 2026",
                    type: "Plantation",
                    description:
                        "Young mango sapling planted in university garden.",
                    imageUrl:
                        "https://images.unsplash.com/photo-1592194996308-7b43878e84a6",
                  ),

                  _buildRequestCard(
                    index: 1,
                    treeName: "Oak Tree",
                    userName: "Emily Davis",
                    date: "Jan 10, 2026",
                    type: "Growth",
                    description:
                        "Growth update after 3 months - showing healthy leaves.",
                    imageUrl:
                        "https://images.unsplash.com/photo-1542273917363-3b1817f69a2d",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper: Stats Card ---
  Widget _buildStatCard(String count, String label, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Text(
            count,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  // --- Helper: Request Card with Verify/Reject logic ---
  Widget _buildRequestCard({
    required int index,
    required String treeName,
    required String userName,
    required String date,
    required String type,
    required String description,
    required String imageUrl,
  }) {
    bool isExpanded = expandedIndex == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User and Tree Info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    treeName,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "by $userName",
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  Text(
                    date,
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
              // Type Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  type,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          // --- Image Section ---
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 180,
                color: Colors.grey[200],
                child: const Icon(
                  Icons.image_not_supported,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: Color(0xFF616161)),
          ),
          const SizedBox(height: 20),

          // Action Buttons
          Row(
            children: [
              // Verify Button
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      expandedIndex = isExpanded ? null : index;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00A844),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Verify",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Reject Button
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    // Reject logic
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Reject",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // --- Comment Box (image_2137c8.png design) ---
          if (isExpanded) ...[
            const SizedBox(height: 15),
            const Divider(),
            const SizedBox(height: 10),
            const Row(
              children: [
                Icon(Icons.comment_outlined, size: 16, color: Colors.grey),
                SizedBox(width: 8),
                Text(
                  "Add Comment (optional)",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              maxLines: 2,
              decoration: InputDecoration(
                hintText: "Enter notes for user...",
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                filled: true,
                fillColor: const Color(0xFFF1F3F4),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() => expandedIndex = null);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A844),
                ),
                child: const Text(
                  "Confirm Verification",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
