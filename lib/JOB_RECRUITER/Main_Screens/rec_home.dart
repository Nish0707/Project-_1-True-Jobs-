import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:true_jobs/JOB_RECRUITER/Main_Screens/rec_application.dart';
import 'package:true_jobs/JOB_RECRUITER/Main_Screens/rec_notification.dart';
import 'package:true_jobs/JOB_RECRUITER/Main_Screens/rec_saved_profile.dart';
import 'package:true_jobs/JOB_RECRUITER/Menu/Post_Job/post_job1.dart';
import 'package:true_jobs/JOB_RECRUITER/Rec_Chate_Screen/rec_chat.dart';
import 'package:true_jobs/JOB_RECRUITER/Rec_payment_screens/subscription.dart';
import 'package:true_jobs/JOB_RECRUITER/Functions_rec/custom_drawer.dart';
import 'package:true_jobs/JOB_RECRUITER/Functions_rec/Search/rec_search.dart'; // Add this import



class RecHome extends StatelessWidget {
  const RecHome({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      drawer: const SmartGlobalDrawer(), // Add the drawer to the Scaffold
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with search bar
              Container(
                decoration: const BoxDecoration(color: Color(0xFF7C329B)),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          // Modified the Icon to an IconButton with an onPressed callback
                          Builder(
                            builder: (context) => IconButton(
                              icon: const Icon(
                                Icons.menu,
                                color: Colors.white,
                                size: 24,
                              ),
                              onPressed: () {
                                Scaffold.of(context).openDrawer();
                              },
                            ),
                          ),
                          SizedBox(width: screenWidth * 0.04),
                          Expanded(
                            child: Container(
                              height: screenHeight * 0.055,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: TextField(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const RecSearch(),
                                    ),
                                  );
                                },
                                decoration: InputDecoration(
                                  hintText: 'Search candidates by role/title',
                                  hintStyle: GoogleFonts.poppins(
                                    color: Colors.grey[500],
                                    fontSize: screenWidth * 0.035,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.search,
                                    color: Colors.grey[400],
                                    size: screenWidth * 0.05,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.03,
                                    vertical: screenHeight * 0.015,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.02),

              // Company info section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                child: Row(
                  children: [
                    Container(
                      width: screenWidth * 0.12,
                      height: screenWidth * 0.12,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(screenWidth * 0.06),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(screenWidth * 0.06),
                        child: Image.asset(
                          'assets/smart_logo.png',
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: Icon(
                                Icons.business,
                                color: Colors.grey,
                                size: screenWidth * 0.05,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Expanded(
                      child: Text(
                        'SMART GLOBAL SOLU...',
                        style: GoogleFonts.poppins(
                          fontSize: screenWidth * 0.035,
                          fontWeight: FontWeight.w600,
                          color: const Color.fromARGB(221, 42, 42, 42),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RecSavedProfile(),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.bookmark_outline,
                        size: screenWidth * 0.08,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RecNotification(),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.notifications_outlined,
                        size: screenWidth * 0.08,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.03),

              // Subscription Plans section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Subscription Plans',
                      style: GoogleFonts.poppins(
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    Row(
                      children: [
                        // Basic Plan
                        Expanded(
                          child: Container(
                            height: screenHeight * 0.15,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF4CAF50), Color(0xFF45a049)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              image: const DecorationImage(
                                image: AssetImage('assets/basic.png'),
                                fit: BoxFit.cover,
                                alignment: Alignment.bottomRight,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: screenWidth * 0.03),
                        // Premium Plan
                        Expanded(
                          child: Container(
                            height: screenHeight * 0.15,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF4CAF50), Color(0xFF45a049)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              image: const DecorationImage(
                                image: AssetImage('assets/premium.png'),
                                fit: BoxFit.cover,
                                alignment: Alignment.bottomRight,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: screenWidth * 0.04),
                        // View Plan Details
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Subscription(),
                              ),
                            );
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View Plan',
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFF7C329B),
                                  fontSize: screenWidth * 0.035,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Details',
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFF7C329B),
                                  fontSize: screenWidth * 0.035,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.04),

              // Post Jobs section
              Container(
                margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                padding: EdgeInsets.all(screenWidth * 0.05),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    // Mobile illustration
                    SizedBox(
                      height: screenHeight * 0.15,
                      width: screenWidth * 0.25,
                      child: Image.asset(
                        'assets/mobile.gif',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const Spacer(),
                    // Post Jobs button
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PostJobScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.06,
                          vertical: screenHeight * 0.015,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFF7C329B),
                            width: 2,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Post Jobs',
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF7C329B),
                                fontSize: screenWidth * 0.035,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: screenWidth * 0.02),
                            Icon(
                              Icons.play_arrow,
                              color: const Color(0xFF7C329B),
                              size: screenWidth * 0.045,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.04),

              // Illustration and text section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                child: Column(
                  children: [
                    // Paper plane illustration
                    SizedBox(
                      height: screenHeight * 0.18,
                      width: screenWidth * 0.3,
                      child: Image.asset(
                        'assets/paperplan.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    Center(
                      child: Text(
                        'Start Posting Jobs to See Listings',
                        style: GoogleFonts.poppins(
                          fontSize: screenWidth * 0.04,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.05),
            ],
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
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.send,
                  color: const Color(0xFF7C329B),
                  size: screenWidth * 0.06,
                ),
                SizedBox(height: screenHeight * 0.005),
                Text(
                  'Job Post',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF7C329B),
                    fontSize: screenWidth * 0.028,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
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
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RecChat()),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    color: Colors.grey[600],
                    size: screenWidth * 0.06,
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
            ),
          ],
        ),
      ),
    );
  }
}

// Custom painter for mobile illustration
class MobileIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[400]!
      ..style = PaintingStyle.fill;

    // Draw phone outline
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.2,
        size.height * 0.1,
        size.width * 0.6,
        size.height * 0.8,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(phoneRect, paint);

    // Draw screen
    final screenPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final screenRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.25,
        size.height * 0.2,
        size.width * 0.5,
        size.height * 0.6,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(screenRect, screenPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
