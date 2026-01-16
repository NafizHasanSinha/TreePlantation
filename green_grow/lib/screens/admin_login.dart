import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:green_grow/admin/admin_home.dart';

class AdminLoginScreen extends StatelessWidget {
  const AdminLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Standard color palette for GreenGrow Admin
    const Color primaryGreen = Color(0xFF00A844);
    const Color darkGreen = Color(0xFF006D32);
    const Color backgroundColor = Color(0xFFF1FDF5);
    const Color inputFieldGrey = Color(0xFFF3F4F6);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- Admin Logo Section ---
              Container(
                padding: const EdgeInsets.all(15),
                decoration: const BoxDecoration(
                  color: primaryGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  color: Colors.white,
                  size: 40,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "Admin Login",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              Text(
                "GreenGrow Administration",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.blueGrey[700],
                ),
              ),
              const SizedBox(height: 40),

              // --- Admin Access Card ---
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(13),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Admin Access",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF002B49),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Admin Email Field
                    _buildLabel("Email"),
                    _buildTextField("Enter admin email", inputFieldGrey),

                    const SizedBox(height: 20),

                    // Admin Password Field
                    _buildLabel("Password"),
                    _buildTextField(
                      "Enter admin password",
                      inputFieldGrey,
                      isPassword: true,
                    ),

                    const SizedBox(height: 30),

                    // Login as Admin Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          Navigator.push(context, 
                            MaterialPageRoute(builder: (context) => const AdminHomeScreen())
                          );
                        },
                        child: Text(
                          "Login as Admin",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Back to User Login Navigation
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.eco_outlined,
                              size: 18,
                              color: primaryGreen,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Back to User Login",
                              style: GoogleFonts.poppins(
                                color: primaryGreen,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.blueGrey[800],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String hint,
    Color bgColor, {
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.poppins(color: Colors.grey[500], fontSize: 14),
        filled: true,
        fillColor: bgColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
