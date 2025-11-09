import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:true_jobs/JOB_RECRUITER/Menu/Post_Job/post_job_success.dart';

class JobPreviewScreen extends StatefulWidget {
  const JobPreviewScreen({super.key});

  @override
  State<JobPreviewScreen> createState() => _JobPreviewScreenState();
}

class _JobPreviewScreenState extends State<JobPreviewScreen> {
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
          "Post New Job",
          style: GoogleFonts.poppins(
            fontSize: isTablet ? 24 : 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: const [
          // You can add actions here if needed
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
          
            // ----- Step Progress Bar -----
            Card(
              elevation: 2,
              margin: EdgeInsets.zero,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: isTablet ? 20 : 10,
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                     
                      _stepConnector(activeGreen, isTablet),
                      _stepItem(
                        "2",
                        "Qualifications",
                        true,
                        activeGreen,
                        Colors.grey.shade400,
                        Colors.black,
                        isTablet,
                      ),
                      _stepConnector(activeGreen, isTablet),
                      _stepItem(
                        "3",
                        "Salary & Interview",
                        true,
                        activeGreen,
                        Colors.grey.shade400,
                        Colors.black,
                        isTablet,
                      ),
                      _stepConnector(activeGreen, isTablet),
                      _stepItem(
                        "4",
                        "Preview",
                        true,
                        activeGreen,
                        Colors.grey.shade400,
                        Colors.black,
                        isTablet,
                      ),
                    ],
                  ),
                ),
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
                            "Job Details",
                            style: GoogleFonts.poppins(
                              fontSize: isTablet ? 18 : 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          IconButton(
                            onPressed: () => _editSection("Job Details"),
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
                        "Hiring For",
                        "SMART GLOBAL SOLUTIONS",
                        isTablet,
                      ),
                      _detailRow(
                        "Job Title/Role",
                        "Flutter Developer",
                        isTablet,
                      ),
                      _detailRow(
                        "Skills",
                        "Flutter & Dart, API integration, version control, debugging and testing, database management, and cross-platform development.",
                        isTablet,
                      ),
                      _detailRow("Looking For", "Male", isTablet),
                      _detailRow(
                        "Job For Physically Challenged?",
                        "Yes",
                        isTablet,
                      ),
                      _detailRow(
                        "Condition Type",
                        "Physical disability",
                        isTablet,
                      ),
                      _detailRow(
                        "Affected Area",
                        "Left leg, left eye",
                        isTablet,
                      ),
                      _detailRow("Shift", "Day, Night", isTablet),
                      _detailRow("Work Mode", "Work From Home", isTablet),
                      _detailRow("Job Type", "Full Time, Part Time", isTablet),
                      _detailRow(
                        "Job Description",
                        "We are seeking a skilled Flutter Developer to join our team and contribute to building high-performance, scalable, and cross-platform development.",
                        isTablet,
                      ),
                      _detailRow(
                        "Benefits",
                        "We are seeking a skilled Flutter Developer to join our team and contribute to building high-performance, scalable, and cross-platform development.",
                        isTablet,
                      ),
                    ]),

                    const SizedBox(height: 20),

                    // ----- Qualifications Title -----
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Qualification",
                            style: GoogleFonts.poppins(
                              fontSize: isTablet ? 18 : 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          IconButton(
                            onPressed: () => _editSection("Qualification"),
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
                      _detailRow("Education", "UG", isTablet),
                      _detailRow("English Proficiency", "Basic", isTablet),
                      _detailRow(
                        "Additional Languages",
                        "Tamil, Japanese, Malayalam",
                        isTablet,
                      ),
                      _detailRow("Hiring For", "Experienced", isTablet),
                      _detailRow("Experience Required", "1 - 2 Yrs", isTablet),
                      _detailRow("Age", "23 - 28", isTablet),
                    ]),

                    const SizedBox(height: 20),

                    // ----- Salary & Interview Title -----
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Salary & Interview",
                            style: GoogleFonts.poppins(
                              fontSize: isTablet ? 18 : 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          IconButton(
                            onPressed: () => _editSection("Salary & Interview"),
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
                      _detailRow("Salary Type", "Fixed + incentive", isTablet),
                      _detailRow(
                        "Pay ₹",
                        "8,000 - 10,000 Monthly\n+ 1,000 (incentive)",
                        isTablet,
                      ),
                      _detailRow("Walk-in Interview", "Yes", isTablet),
                      _detailRow(
                        "Walk-in Address",
                        "No.22 B, 9th Street, Sri Krishna Nagar, Irugur, Coimbatore, Tamil Nadu - 641103",
                        isTablet,
                      ),
                      _detailRow(
                        "Date & Timing",
                        "25/02/2025 to 15/03/2025\n10:00 AM to 04:00 PM",
                        isTablet,
                      ),
                      _detailRow(
                        "Can applicants call you directly after applied the job?",
                        "Yes",
                        isTablet,
                      ),
                      _phoneRow("+91 9876543210", isTablet),
                      _detailRow(
                        "Can applicants WhatsApp you personally?",
                        "Yes",
                        isTablet,
                      ),
                      _whatsappRow("+91 9876543210", isTablet),
                      Text(
                        "Candidate screening questions",
                        style: GoogleFonts.poppins(
                          fontSize: isTablet ? 14 : 13,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF772B88),
                        ),
                      ),
                      _detailRow(
                        "Q1. Are you willing to relocate?",
                        "Yes",
                        isTablet,
                      ),
                    ]),

                    SizedBox(height: isTablet ? 40 : 30),

                    // ----- Action Buttons -----
                    Column(
                      children: [
                        // Confirm Button
                        SizedBox(
                          width: double.infinity,
                          height: isTablet ? 55 : 50,
                          child: ElevatedButton(
                            onPressed: _confirmJob,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: purpleColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              "Confirm",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isTablet ? 18 : 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Save for later Button
                        SizedBox(
                          width: double.infinity,
                          height: isTablet ? 55 : 50,
                          child: OutlinedButton(
                            onPressed: _saveForLater,
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Colors.grey.shade400),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              "Save for later",
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: isTablet ? 18 : 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Delete Post Button
                        SizedBox(
                          width: double.infinity,
                          height: isTablet ? 55 : 50,
                          child: OutlinedButton(
                            onPressed: _deletePost,
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.red),
                              backgroundColor: Colors.red.shade50,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              "Delete Post",
                              style: TextStyle(
                                color: Colors.purple,
                                fontSize: isTablet ? 18 : 16,
                                fontWeight: FontWeight.w500,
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
          ],
        ),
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
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PostJobSuccess()),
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
