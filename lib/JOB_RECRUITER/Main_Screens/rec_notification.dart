import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import Google Fonts
import 'package:true_jobs/JOB_RECRUITER/Main_Screens/rec_application.dart';
import 'package:true_jobs/JOB_RECRUITER/Main_Screens/rec_home.dart';
import 'package:true_jobs/JOB_RECRUITER/Rec_Chate_Screen/rec_chat.dart';

class RecNotification extends StatelessWidget {
  const RecNotification({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsiveness
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    // Define responsive sizes for text and padding
    final double titleFontSize =
        screenWidth * 0.07; // ~28px on a 400px width phone
    final double subtitleFontSize =
        screenWidth * 0.04; // ~16px on a 400px width phone
    final double buttonFontSize =
        screenWidth * 0.045; // ~18px on a 400px width phone
    final double verticalPadding = screenHeight * 0.02;
    final double horizontalPadding = screenWidth * 0.05;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C329B), // Purple color for AppBar
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Notification",
          style: GoogleFonts.poppins(
            fontSize:
                screenWidth * 0.05, // Responsive font size for app bar title
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Speaker image
                Image.asset(
                  'assets/speaker.png', // Ensure 'speaker.png' is in your assets folder
                  width: screenWidth * 0.6, // Responsive width
                  height:
                      screenWidth *
                      0.6, // Responsive height (keeping aspect ratio)
                  fit: BoxFit.contain,
                ),
                SizedBox(height: screenHeight * 0.05), // Responsive spacing
                // "Stay tuned!" text
                Text(
                  "Stay tuned!",
                  style: GoogleFonts.poppins(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: screenHeight * 0.02), // Responsive spacing
                // Description text
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
                  child: Text(
                    "We'll update you on your job applications and share helpful information to support your job search.",
                    style: GoogleFonts.poppins(
                      fontSize: subtitleFontSize,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey.shade700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: screenHeight * 0.06), // Responsive spacing
                // "Search Jobs" button
                SizedBox(
                  width: screenWidth * 0.8, // Responsive button width
                  height: screenHeight * 0.06, // Responsive button height
                  child: ElevatedButton(
                    onPressed: () {
                      // Implement navigation to job search or desired action
                      Navigator.pop(context); // Example: go back
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFF7C329B,
                      ), // Button background color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: screenHeight * 0.015,
                      ), // Responsive padding
                    ),
                    child: Text(
                      "Search Jobs",
                      style: GoogleFonts.poppins(
                        fontSize: buttonFontSize,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(
          vertical: screenHeight * 0.015,
          horizontal: screenWidth * 0.02,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Job Post
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RecHome()),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.send,
                    color: Colors.grey[600],
                    size: screenWidth * 0.06,
                  ),
                  SizedBox(height: screenHeight * 0.005),
                  Text(
                    'Job Post',
                    style: GoogleFonts.inter(
                      color: Colors.grey[600],
                      fontSize: screenWidth * 0.028,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            // Applications (Active tab)
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ApplicationScreen1(),
                  ),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.description_outlined,
                    color: Colors.grey[600],
                    size: screenWidth * 0.06,
                  ),
                  SizedBox(height: screenHeight * 0.005),
                  Text(
                    'Applications',
                    style: GoogleFonts.inter(
                      color: Colors.grey[600],
                      fontSize: screenWidth * 0.028,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            // Messages
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RecChat()),
                    );
                  },
                  icon: Icon(
                    Icons.chat_bubble_outline,
                    color: Colors.grey[600],
                    size: screenWidth * 0.06,
                  ),
                ),
                SizedBox(height: screenHeight * 0.005),
                Text(
                  'Messages',
                  style: GoogleFonts.inter(
                    color: Colors.grey[600],
                    fontSize: screenWidth * 0.028,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
