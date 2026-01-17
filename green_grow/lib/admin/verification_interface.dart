import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VerificationInterfaceScreen extends StatefulWidget {
  const VerificationInterfaceScreen({super.key});

  @override
  State<VerificationInterfaceScreen> createState() =>
      _VerificationInterfaceScreenState();
}

class _VerificationInterfaceScreenState
    extends State<VerificationInterfaceScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  static Color primaryGreen = Color(0xFF00A844);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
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
            decoration: BoxDecoration(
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
                      "Verification Interface",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      "Approve or reject submissions",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // --- Custom Tab Bar (Exact Design) ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                color: const Color(0xFFE9ECEF),
                borderRadius: BorderRadius.circular(25),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.white,
                ),
                labelColor: Colors.black,
                unselectedLabelColor: Colors.black54,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                tabs: const [
                  Tab(text: "All (4)"),
                  Tab(text: "Plantations (2)"),
                  Tab(text: "Growth (2)"),
                ],
              ),
            ),
          ),

          // --- Tab Bar View ---
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAllTab(), // All (4)
                _buildPlantationsTab(), // Plantations (2)
                _buildGrowthTab(), // Growth (2)
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- TAB 1: ALL SUBMISSIONS ---
  Widget _buildAllTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildVerificationCard(
          title: "Mango Tree",
          type: "Plantation",
          userName: "Sarah Johnson",
          location: "Campus Garden, Block A",
          date: "2025-01-08",
          message: "New plantation request submitted",
          isPlantation: true,
        ),
        _buildVerificationCard(
          title: "Rose Bush",
          type: "Growth Update",
          userName: "Michael Chen",
          date: "2025-01-09",
          message: "Height: 30 cm. First blooms appeared.",
          isPlantation: false,
        ),
      ],
    );
  }

  // --- TAB 2: PLANTATIONS ---
  Widget _buildPlantationsTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildVerificationCard(
          title: "Mango Tree",
          type: "Plantation",
          userName: "Sarah Johnson",
          location: "Campus Garden, Block A",
          date: "2025-01-08",
          message: "New plantation request submitted",
          isPlantation: true,
        ),
        _buildVerificationCard(
          title: "Oak Tree",
          type: "Plantation",
          userName: "Emily Davis",
          location: "Main Entrance",
          date: "2025-01-10",
          message: "New tree planted at entrance area",
          isPlantation: true,
        ),
      ],
    );
  }

  // --- TAB 3: GROWTH UPDATES ---
  Widget _buildGrowthTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildVerificationCard(
          title: "Rose Bush",
          type: "Growth Update",
          userName: "Michael Chen",
          date: "2025-01-09",
          message: "Height: 30 cm. First blooms appeared.",
          isPlantation: false,
        ),
        _buildVerificationCard(
          title: "Tulsi Plant",
          type: "Growth Update",
          userName: "James Wilson",
          date: "2025-01-10",
          message: "Significant growth after organic fertilizer",
          isPlantation: false,
        ),
      ],
    );
  }

  // --- Helper Widget: Verification Card (Exact UI Matching) ---
  Widget _buildVerificationCard({
    required String title,
    required String type,
    required String userName,
    String? location,
    required String date,
    required String message,
    required bool isPlantation,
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
          // Image Placeholder
          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.image_outlined,
              size: 45,
              color: Color(0xFFA5D6A7),
            ),
          ),
          const SizedBox(height: 15),

          // Header: Icon + Title + Status
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isPlantation ? Icons.park_outlined : Icons.park_outlined,
                  color: primaryGreen,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Column(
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
                  Text(
                    type,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF9C3),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  "Pending",
                  style: TextStyle(
                    color: Color(0xFF854D0E),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          // Info Rows
          _buildInfoRow(Icons.person_outline, userName),
          if (location != null) ...[
            const SizedBox(height: 6),
            _buildInfoRow(Icons.location_on_outlined, location),
          ],
          const SizedBox(height: 6),
          _buildInfoRow(Icons.calendar_today_outlined, date),

          const SizedBox(height: 15),

          // Message Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              message,
              style: const TextStyle(color: Colors.black87, fontSize: 13),
            ),
          ),

          const SizedBox(height: 20),

          // Buttons: Approve & Reject
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.check_circle_outline,
                    size: 18,
                    color: Colors.white,
                  ),
                  label: const Text(
                    "Approve",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.cancel_outlined,
                    size: 18,
                    color: Colors.red,
                  ),
                  label: const Text(
                    "Reject",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Color(0xFFFFCCCC)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: primaryGreen),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}
