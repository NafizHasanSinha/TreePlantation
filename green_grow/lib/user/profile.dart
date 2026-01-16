import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:green_grow/screens/login.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF00A844);
    const Color lightBgColor = Color(0xFFF8F9FA);
    const Color titleBlue = Color(0xFF002B49);

    return Scaffold(
      backgroundColor: lightBgColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Header Section ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 60,
                bottom: 40,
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
                      Text(
                        "Profile",
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 60, color: Colors.grey),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "John Doe",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.email_outlined,
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "john.doe@university.edu",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Member since September 2025",
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 13,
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
                  _buildSectionTitle("My Contributions", titleBlue),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: _cardDecoration(),
                    child: Column(
                      children: [
                        _buildStatRow(
                          Icons.park,
                          "Trees Planted",
                          "12",
                          const Color(0xFFE8F5E9),
                          primaryGreen,
                        ),
                        const Divider(height: 25),
                        _buildStatRow(
                          Icons.check_circle,
                          "Trees Verified",
                          "8",
                          const Color(0xFFE8F5E9),
                          primaryGreen,
                        ),
                        const Divider(height: 25),
                        _buildStatRow(
                          Icons.edit_note,
                          "Growth Updates",
                          "15",
                          const Color(0xFFE8F5E9),
                          primaryGreen,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  _buildSectionTitle("Achievements", titleBlue),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildAchievementCard(
                        "First Plant",
                        Icons.emoji_events,
                        Colors.orange[100]!,
                        Colors.orange[800]!,
                      ),
                      _buildAchievementCard(
                        "10 Trees",
                        Icons.local_florist,
                        Colors.green[100]!,
                        Colors.green[800]!,
                      ),
                      _buildAchievementCard(
                        "Active User",
                        Icons.star,
                        Colors.blue[100]!,
                        Colors.blue[800]!,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  _buildSectionTitle("Recent Activity", titleBlue),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: _cardDecoration(),
                    child: Column(
                      children: [
                        _buildActivityItem(
                          "Added Mango Tree",
                          "Jan 10, 2026",
                          Icons.park_outlined,
                        ),
                        _buildActivityItem(
                          "Growth Update - Oak Tree",
                          "Jan 9, 2026",
                          Icons.show_chart,
                        ),
                        _buildActivityItem(
                          "Set Watering Reminder",
                          "Jan 8, 2026",
                          Icons.water_drop_outlined,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  _buildSectionTitle("Settings", titleBlue),
                  Container(
                    decoration: _cardDecoration(),
                    child: Column(
                      children: [
                        _buildSettingsTile(
                          Icons.person_outline,
                          "Edit Profile",
                        ),
                        _buildSettingsTile(
                          Icons.notifications_none,
                          "Notification Settings",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.logout, color: Colors.red),
                      label: Text(
                        "Logout",
                        style: GoogleFonts.poppins(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildSectionTitle(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  Widget _buildStatRow(
    IconData icon,
    String label,
    String value,
    Color bg,
    Color iconCol,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconCol),
        ),
        const SizedBox(width: 15),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: iconCol,
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementCard(
    String title,
    IconData icon,
    Color bg,
    Color iconCol,
  ) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconCol, size: 30),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: iconCol,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String title, String date, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey[100],
            child: Icon(icon, size: 18, color: Colors.green),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                date,
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[700]),
      title: Text(title, style: GoogleFonts.poppins(fontSize: 15)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}