// ignore_for_file: unused_element, unused_local_variable

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:true_jobs/JOB_RECRUITER/Menu/Company_profile/basic_detail.dart';
import 'package:true_jobs/JOB_RECRUITER/Menu/Company_profile/company_details.dart';
import 'package:true_jobs/JOB_RECRUITER/Menu/Company_profile/kyc.dart';

class CompanyProfileScreen extends StatefulWidget {
  const CompanyProfileScreen({super.key});

  @override
  State<CompanyProfileScreen> createState() => CompanyProfileScreenState();
}

class CompanyProfileScreenState extends State<CompanyProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final purpleColor = const Color(0xFF772B88);
    final activeGreen = const Color(0xFF19893F);
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: purpleColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Company Profile",
          style: GoogleFonts.poppins(
            fontSize: isTablet ? 24 : 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          // ----- Step Progress Bar -----
          Card(
            elevation: 2,
            margin: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),

          // ----- Form Body -----
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(isTablet ? 30 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ----- Job Details Title -----
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Basic Details",
                          style: GoogleFonts.poppins(
                            fontSize: isTablet ? 18 : 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BasicDetail(),
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.edit_outlined,
                            color: purpleColor,
                            size: isTablet ? 24 : 20,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ----- Job Details Section -----
                  _sectionBox(isTablet, [
                    _detailRow(
                      "Company Details ",
                      "SMART GLOBAL SOLUTIONS",
                      isTablet,
                    ),
                    _detailRow(
                      "Mail id",
                      "hrmsmartglobalsolutions.in",
                      isTablet,
                    ),
                    _detailRow("Mobile number", "+91 9876543210", isTablet),
                    _detailRow("GST No.", "33ADWFS21640128", isTablet),
                  ]),

                  const SizedBox(height: 20),

                  // ----- Qualifications Title -----
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Company Details",
                          style: GoogleFonts.poppins(
                            fontSize: isTablet ? 18 : 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CompanyDetails(),
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.edit_outlined,
                            color: purpleColor,
                            size: isTablet ? 24 : 20,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ----- Qualifications Section -----
                  _sectionBox(isTablet, [
                    _detailRow("Industry/domain", "Industry/domain", isTablet),
                    _detailRow("Company size", "20 - 35 Members", isTablet),
                    _detailRow("Year of establishment", "2017", isTablet),
                    _detailRow(
                      "Website",
                      "https://smartglobalsolutions.in",
                      isTablet,
                    ),
                    _detailRow(
                      "Address",
                      "No.22 B, 9th Street, Sri Krishna Nagar, Irugur, Coimbatore, Tamil Nadu 641103",
                      isTablet,
                    ),
                    _detailRow("Company Logo", "assets/logo.png", isTablet),
                    _detailRow(
                      "What We Do!",
                      "At Smart Global Solutions, we specialize in delivering cutting-edge IT solutions that drive business growth and efficiency. Our expert team harnesses the power of technology and innovation to meet the unique needs of our clients. ✅ Custom Software Development We design and develop tailored software ...view more ",
                      isTablet,
                    ),
                  ]),

                  const SizedBox(height: 20),

                  // ----- Salary & Interview Title -----
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "KYC Details",
                          style: GoogleFonts.poppins(
                            fontSize: isTablet ? 18 : 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Kyc()),
                            );
                          },
                          icon: Icon(
                            Icons.edit_outlined,
                            color: purpleColor,
                            size: isTablet ? 24 : 20,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ----- Salary & Interview Section -----
                  _sectionBox(isTablet, [
                    _detailRow("PAN No.", "PAN No.", isTablet),
                    _detailRow("CIN No.", "99596562345644", isTablet),
                  ]),

                  SizedBox(height: isTablet ? 40 : 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Section Box
  Widget _sectionBox(bool isTablet, List<Widget> children) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: isTablet ? 18 : 12),
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 20 : 14,
        vertical: isTablet ? 18 : 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _stepItem(
    String number,
    String label,
    bool active,
    Color activeColor,
    Color inactiveCircle,
    Color inactiveText,
    bool isTablet,
  ) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: isTablet ? 15 : 13,
            fontWeight: FontWeight.w500,
            color: active ? activeColor : inactiveText,
          ),
        ),
        const SizedBox(height: 6),
        CircleAvatar(
          radius: isTablet ? 16 : 14,
          backgroundColor: active ? activeColor : inactiveCircle,
          child: Text(
            number,
            style: TextStyle(color: Colors.white, fontSize: isTablet ? 14 : 12),
          ),
        ),
      ],
    );
  }

  Widget _stepConnector(Color color, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: SizedBox(
        width: isTablet ? 40 : 30,
        height: 2,
        child: CustomPaint(
          painter: UnderscoreLinePainter(
            color: color,
            segmentWidth: 6,
            spacing: 5,
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: isTablet ? 14 : 13,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF772B88),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: isTablet ? 14 : 13,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _phoneRow(String phoneNumber, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            Icons.phone,
            color: Colors.grey.shade600,
            size: isTablet ? 20 : 18,
          ),
          const SizedBox(width: 8),
          Text(
            phoneNumber,
            style: GoogleFonts.poppins(
              fontSize: isTablet ? 14 : 13,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _whatsappRow(String phoneNumber, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            Icons.message,
            color: const Color(0xFF25D366),
            size: isTablet ? 20 : 18,
          ),
          const SizedBox(width: 8),
          Text(
            phoneNumber,
            style: GoogleFonts.poppins(
              fontSize: isTablet ? 14 : 13,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  void _editSection(String sectionName) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Edit $sectionName section')));
  }

  void _confirmJob() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Job Post'),
        content: const Text('Are you sure you want to post this job?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Job posted successfully!')),
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _saveForLater() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Job saved as draft')));
  }

  void _deletePost() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Job Post'),
        content: const Text('Are you sure you want to delete this job post? '),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Job post deleted')));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// ----- Underscore Line Painter -----
class UnderscoreLinePainter extends CustomPainter {
  final Color color;
  final double segmentWidth;
  final double spacing;

  UnderscoreLinePainter({
    required this.color,
    this.segmentWidth = 8,
    this.spacing = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square;

    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + segmentWidth, size.height / 2),
        paint,
      );
      startX += segmentWidth + spacing;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
