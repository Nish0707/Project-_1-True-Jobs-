import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:true_jobs/JOB_RECRUITER/Main_Screens/rec_home.dart';

class PostJobSuccess extends StatefulWidget {
  const PostJobSuccess({super.key});

  @override
  State<PostJobSuccess> createState() => _PostJobSuccessState();
}

class _PostJobSuccessState extends State<PostJobSuccess> {
  @override
  void initState() {
    super.initState();
    // Add timer for navigation
    Timer(const Duration(seconds: 4), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (BuildContext context) => const RecHome(), // Your target screen
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get the screen size for responsive design
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // Define the custom purple color
    const purpleColor = Color(0xFF7C329B);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                'assets/mobilesuccess.gif', // Placeholder, replace with your actual GIF path
                height: screenHeight * 0.35,
              ),

              // "Job Posted" text
              Text(
                'Job Posted',
                style: GoogleFonts.poppins(
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w400,
                  color: purpleColor,
                ),
              ),

              // "Successfully!" text
              Text(
                'Successfully!',
                style: GoogleFonts.poppins(
                  fontSize: screenWidth * 0.06,
                  fontWeight: FontWeight.bold,
                  color: purpleColor,
                ),
              ),

              SizedBox(height: screenHeight * 0.02),

              // Description text
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                  ),
                  children: [
                    const TextSpan(text: "Visit the ‘"),
                    TextSpan(
                      text: "Applications",
                      style: GoogleFonts.poppins(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w400,
                        color: purpleColor,
                      ),
                    ),
                    const TextSpan(
                      text:
                          "’ section to view your job post and receive candidate applications",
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
}
