import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentHistory extends StatelessWidget {
  const PaymentHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isTablet = screenWidth > 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.08),
        child: AppBar(
          backgroundColor: const Color(0xFF7C329B),
          elevation: 0,
          leading: Padding(
            padding: EdgeInsets.only(left: screenWidth * 0.04),
            child: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: isTablet ? 28 : 24,
              ),
            ),
          ),
          title: Text(
            'Payment History',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: isTablet ? 22 : 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          titleSpacing: 0,
        ),
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.04,
              vertical: screenHeight * 0.02,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Entries Dropdown
                Row(
                  children: [
                    Text(
                      'Entries:',
                      style: GoogleFonts.poppins(
                        fontSize: isTablet ? 16 : 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Container(
                      height: screenHeight * 0.05,
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.03,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: '10',
                          items: ['10', '25', '50', '100'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: GoogleFonts.poppins(
                                  fontSize: isTablet ? 15 : 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {},
                          icon: Icon(
                            Icons.arrow_drop_down,
                            size: isTablet ? 22 : 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                // History Dropdown
                Row(
                  children: [
                    Text(
                      'History',
                      style: GoogleFonts.poppins(
                        fontSize: isTablet ? 16 : 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Container(
                      height: screenHeight * 0.05,
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.03,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: '1 week',
                          items: ['1 week', '1 month', '3 months', '6 months']
                              .map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(
                                    value,
                                    style: GoogleFonts.poppins(
                                      fontSize: isTablet ? 15 : 13,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                );
                              })
                              .toList(),
                          onChanged: (String? newValue) {},
                          icon: Icon(
                            Icons.arrow_drop_down,
                            size: isTablet ? 22 : 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Payment List
          Expanded(
            child: Container(
              margin: EdgeInsets.all(screenWidth * 0.04),
              child: ListView(
                children: [
                  _buildPaymentItem(
                    context: context,
                    screenWidth: screenWidth,
                    screenHeight: screenHeight,
                    isTablet: isTablet,
                    title: 'To job post',
                    subtitle: '-Flutter developer',
                    subscription: 'Subscription: Basic plan',
                    amount: '₹ 799',
                    status: 'Paid',
                    isPaid: true,
                    date: '28/03/2024',
                    time: '2:40 pm',
                  ),
                  SizedBox(height: screenHeight * 0.015),
                  _buildPaymentItem(
                    context: context,
                    screenWidth: screenWidth,
                    screenHeight: screenHeight,
                    isTablet: isTablet,
                    title: 'To job post',
                    subtitle: '-Flutter developer',
                    subscription: 'Subscription: Basic plan',
                    amount: '₹ 799',
                    status: 'Failed',
                    isPaid: false,
                    date: '28/03/2024',
                    time: '2:40 pm',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentItem({
    required BuildContext context,
    required double screenWidth,
    required double screenHeight,
    required bool isTablet,
    required String title,
    required String subtitle,
    required String subscription,
    required String amount,
    required String status,
    required bool isPaid,
    required String date,
    required String time,
  }) {
    return Container(
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Purple Circle with Clock Icon
              Container(
                width: isTablet ? 50 : 40,
                height: isTablet ? 50 : 40,
                decoration: const BoxDecoration(
                  color: Color(0xFF7C329B),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.access_time,
                  color: Colors.white,
                  size: isTablet ? 26 : 20,
                ),
              ),
              SizedBox(width: screenWidth * 0.04),
              // Content Section
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      title,
                                      style: GoogleFonts.poppins(
                                        fontSize: isTablet ? 17 : 15,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    subtitle,
                                    style: GoogleFonts.poppins(
                                      fontSize: isTablet ? 16 : 14,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xFF7C329B),
                                    ),
                                  ),
                                  SizedBox(width: screenWidth * 0.01),
                                  Icon(
                                    Icons.open_in_new,
                                    size: isTablet ? 18 : 14,
                                    color: Color(0xFF7C329B),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Text(
                          amount,
                          style: GoogleFonts.poppins(
                            fontSize: isTablet ? 17 : 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          subscription,
                          style: GoogleFonts.poppins(
                            fontSize: isTablet ? 15 : 13,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.025,
                            vertical: screenHeight * 0.005,
                          ),
                          decoration: BoxDecoration(
                            color: isPaid
                                ? Colors.green.shade100
                                : Colors.red.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            status,
                            style: GoogleFonts.poppins(
                              fontSize: isTablet ? 13 : 11,
                              fontWeight: FontWeight.w500,
                              color: isPaid
                                  ? Colors.green.shade700
                                  : Colors.red.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.015),
          // Bottom Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Invoice Button
              if (isPaid)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.008,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade600,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.file_download,
                        color: Colors.white,
                        size: isTablet ? 18 : 14,
                      ),
                      SizedBox(width: screenWidth * 0.01),
                      Text(
                        'Invoice',
                        style: GoogleFonts.poppins(
                          fontSize: isTablet ? 14 : 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              // Date and Time
              Text(
                '$date  $time',
                style: GoogleFonts.poppins(
                  fontSize: isTablet ? 14 : 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
