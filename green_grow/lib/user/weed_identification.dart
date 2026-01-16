import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeedIdentificationScreen extends StatelessWidget {
  const WeedIdentificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Exact Colors from your images
    const Color primaryGreen = Color(0xFF00A844);
    const Color titleBlue = Color(0xFF002B49);
    const Color inputFieldBg = Color(
      0xFFF1F3F4,
    ); // image_1fd709 er input background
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
                        "Weed Identification",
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
                      "Track and identify unwanted plants",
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
                  // --- Photo Upload Section (Matching image_12a44d.png) ---
                  _buildInputWrapper(
                    label: "Upload Weed Photo",
                    child: Container(
                      width: double.infinity,
                      height: 160,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.white,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.grey,
                            size: 40,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Tap to upload photo",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              color: titleBlue,
                            ),
                          ),
                          const Text(
                            "PNG, JPG up to 5MB",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // --- Growth Note Section (New - From image_1fd709.png) ---
                  _buildInputWrapper(
                    label: "Growth Note",
                    child: TextField(
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText:
                            "Describe the growth progress, health, any observations...",
                        hintStyle: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                        filled: true,
                        fillColor: inputFieldBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // --- Update Date Section (New - From image_1fd709.png) ---
                  _buildInputWrapper(
                    label: "Update Date",
                    child: TextField(
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: "mm/dd/yyyy",
                        hintStyle: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        filled: true,
                        fillColor: inputFieldBg,
                        suffixIcon: const Icon(
                          Icons.calendar_today_outlined,
                          color: Colors.grey,
                          size: 20,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // --- Submit Button (From image_1fd709.png) ---
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Identify Weed",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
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

  // --- Helper Widget to wrap inputs with label and white background card ---
  Widget _buildInputWrapper({required String label, required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 5),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF002B49),
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
