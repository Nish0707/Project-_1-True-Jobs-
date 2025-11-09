import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Credits extends StatelessWidget {
  const Credits({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isTablet = screenWidth > 600;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C329B),
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          'Get More Credits',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: isTablet ? 22 : 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Text
              Text(
                'Need more credits to unlock\ncandidate profiles?',
                style: GoogleFonts.poppins(
                  fontSize: isTablet ? 20 : 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              // Subtext
              Text(
                'Choose a plan below and continue hiring\nwithout limits.',
                style: GoogleFonts.poppins(
                  fontSize: isTablet ? 16 : 12,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),

              SizedBox(height: screenHeight * 0.04),

              // Basic Plan Card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(screenWidth * 0.05),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Basic',
                      style: GoogleFonts.poppins(
                        fontSize: isTablet ? 20 : 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Credits info
                    Text(
                      '10 Credits',
                      style: GoogleFonts.poppins(
                        fontSize: isTablet ? 16 : 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),

                    Text(
                      'Valid for 30 days',
                      style: GoogleFonts.poppins(
                        fontSize: isTablet ? 14 : 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.005),

                    Row(
                      children: [
                        Text(
                          'For small hiring needs',
                          style: GoogleFonts.poppins(
                            fontSize: isTablet ? 14 : 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(width: 103),
                         RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '₹ ',
                                    style: GoogleFonts.poppins(
                                      fontSize: isTablet ? 28 : 24,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green[600],
                                    ),
                                  ),
                                  TextSpan(
                                    text: '199',
                                    style: GoogleFonts.poppins(
                                      fontSize: isTablet ? 28 : 24,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      ],
                    ),

                    SizedBox(height: screenHeight * 0.02),

                    // Price and Buy Button Row
                    SizedBox(
                       width: screenWidth * 0.8,

                      child: ElevatedButton(
                        onPressed: () {
                          // Handle basic plan purchase
                          _showPurchaseDialog(context, 'Basic', '₹199');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7C329B),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.08,
                            vertical: screenHeight * 0.015,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Buy Now',
                          style: GoogleFonts.poppins(
                            fontSize: isTablet ? 16 : 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.03),

              // Pro Plan Card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(screenWidth * 0.05),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Pro',
                                style: GoogleFonts.poppins(
                                  fontSize: isTablet ? 20 : 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: screenWidth * 0.03,
                                  vertical: screenHeight * 0.008,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green[600],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Popular',
                                  style: GoogleFonts.poppins(
                                    fontSize: isTablet ? 12 : 10,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: screenHeight * 0.02),

                          // Credits info
                          Text(
                            '30 Credits',
                            style: GoogleFonts.poppins(
                              fontSize: isTablet ? 16 : 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.01),

                          Text(
                            'Valid for 90 days',
                            style: GoogleFonts.poppins(
                              fontSize: isTablet ? 14 : 12,
                              color: Colors.grey[400],
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.005),

                          Row(
                            children: [
                              Text(
                                'Best for regular hiring needs',
                                style: GoogleFonts.poppins(
                                  fontSize: isTablet ? 14 : 12,
                                  color: Colors.grey[400],
                                ),
                              ),

                              SizedBox(width: 60),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '₹ ',
                                      style: GoogleFonts.poppins(
                                        fontSize: isTablet ? 28 : 24,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.green[400],
                                      ),
                                    ),
                                    TextSpan(
                                      text: '499',
                                      style: GoogleFonts.poppins(
                                        fontSize: isTablet ? 28 : 24,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.green[400],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: screenHeight * 0.02),

                          // Price and Buy Button Row
                          SizedBox(
                            width: screenWidth * 0.8, 
                            child: ElevatedButton(
                              onPressed: () {
                                _showPurchaseDialog(context, 'Pro', '₹499');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black87,
                                padding: EdgeInsets.symmetric(
                                  vertical: screenHeight * 0.015,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                'Buy Now',
                                style: GoogleFonts.poppins(
                                  fontSize: isTablet ? 16 : 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.04),

              // Bottom info
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Color(0xFF7C329B),
                    size: isTablet ? 40 : 26,
                  ),
                  SizedBox(width: screenWidth * 0.02),
                  Flexible(
                    child: Text(
                      '1 credit = 1 full candidate profile view',
                      style: GoogleFonts.poppins(
                        fontSize: isTablet ? 14 : 15,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPurchaseDialog(BuildContext context, String plan, String price) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text(
            'Purchase $plan Plan',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          content: Text(
            'You are about to purchase the $plan plan for $price. Continue?',
            style: GoogleFonts.poppins(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: GoogleFonts.poppins(color: Colors.grey[600]),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Add your purchase logic here
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Purchase initiated for $plan plan!',
                      style: GoogleFonts.poppins(),
                    ),
                    backgroundColor: const Color(0xFF7C329B),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C329B),
              ),
              child: Text(
                'Confirm',
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
