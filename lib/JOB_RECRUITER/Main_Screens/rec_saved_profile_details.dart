import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecSavedProfileDetails extends StatefulWidget {
  const RecSavedProfileDetails({super.key});

  @override
  State<RecSavedProfileDetails> createState() => _RecSavedProfileDetailsState();
}

class _RecSavedProfileDetailsState extends State<RecSavedProfileDetails> {
  int _selectedTab = 0;

  static const Color primaryColor = Color(0xFF7B2B91);
  static const Color selectedGreenColor = Color(0xFF4CAF50);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Saved Profile",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                "Avail:\n9 credits",
                textAlign: TextAlign.right,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        // You can further use constraints.maxWidth to adapt UI if needed.
        return SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage("assets/demo1.png"),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Marvin McKinney",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.location_on,
                                size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                "Coimbatore",
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: Colors.grey[700],
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 20),

              // Tabs with dynamic width
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.zero,
                child: Row(
                  children: [
                    _buildTab(context, "About me", 0),
                    const SizedBox(width: 20),
                    _buildTab(context, "Qualifications", 1),
                    const SizedBox(width: 20),
                    _buildTab(context, "Resume", 2),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              if (_selectedTab == 0) _buildAboutMeTab(screenWidth),
              if (_selectedTab == 1) _buildQualificationTab(screenWidth),
              if (_selectedTab == 2) _buildResumeTab(),

              const SizedBox(height: 20),
              if (_selectedTab != 2)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon:
                    const Icon(Icons.chat_bubble_outline, color: Colors.white),
                    label: Text(
                      "Chat With Applicant",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildTab(BuildContext context, String text, int index) {
    bool isActive = _selectedTab == index;
    Color activeColor;

    if (index == 2) {
      activeColor = isActive ? primaryColor : Colors.black;
    } else {
      activeColor = isActive ? selectedGreenColor : Colors.black;
    }

    return InkWell(
      onTap: () {
        setState(() {
          _selectedTab = index;
        });
      },
      child: Container(
        constraints: BoxConstraints(
          minWidth: 80,
          maxWidth: MediaQuery.of(context).size.width / 3,
        ),
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: GoogleFonts.poppins(
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                fontSize: 14,
                color: activeColor,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Container(
              height: 3,
              width: double.infinity,
              decoration: BoxDecoration(
                color: isActive ? activeColor : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildAboutMeTab(double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Applied Job Info
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  "Job",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: "Applied for: ",
                    style: GoogleFonts.poppins(fontSize: 13, color: Colors.black),
                    children: [
                      TextSpan(
                        text: "Flutter Developer",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                      const TextSpan(text: "\n"),
                      TextSpan(
                        text: "Applied on: 03/02/2025",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),

        const SizedBox(height: 20),
        Text("Personal Details",
            style:
            GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15)),
        const SizedBox(height: 10),
        _buildInfoCard([
          _buildInfoRow(Icons.person, "Male, 25 yr"),
          _buildInfoRow(Icons.email, "samples24@gmail.com"),
          _buildInfoRow(Icons.phone, "+91 9876543210"),
          _buildInfoRow(Icons.location_on, "Coimbatore, Tamil Nadu - 641103"),
          _buildInfoRow(Icons.work_history, "2 Yrs 5 Mos"),
        ]),

        const SizedBox(height: 20),

        Text("Job Preference",
            style:
            GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15)),
        const SizedBox(height: 10),
        _buildInfoCard([
          _buildPreferenceRow("Preferred job role", [
            "Flutter Developer",
            "Android developer",
            "IOS developer",
          ]),
          _buildTextRow("Preferred Shift", "Day & Night"),
          _buildTextRow("Work Mode", "In-Office | Hybrid | Field Work"),
          _buildTextRow("Job Type", "Full Time | Internship"),
          _buildTextRow("Salary Expectation", "₹ 25,000 /month"),
          _buildTextRow("Willing to Relocate", "Anywhere in India"),
        ]),
      ],
    );
  }

  Widget _buildQualificationTab(double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Qualification",
            style:
            GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15)),
        const SizedBox(height: 10),

        _buildInfoCard([
          Text("Education",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: primaryColor)),
          const SizedBox(height: 6),
          Text("Highest Qualification: UG",
              style: GoogleFonts.poppins(fontSize: 13)),
          const SizedBox(height: 4),
          Text("B.E. Artificial Intelligence Engineering",
              style:
              GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
          Text("Batch: 2018", style: GoogleFonts.poppins(fontSize: 12)),
        ]),

        const SizedBox(height: 12),

        _buildInfoCard([
          Text("Skills",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: primaryColor)),
          const SizedBox(height: 6),
          _buildBullet("Flutter Developer"),
          _buildBullet("Android developer"),
          _buildBullet("IOS developer"),
          _buildBullet("Debugging & Testing"),
          _buildBullet("Database Knowledge"),
          _buildBullet("Cross-Platform Development"),
        ]),

        const SizedBox(height: 12),
        _buildInfoCard([
          Text("Certifications",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: primaryColor)),
          const SizedBox(height: 6),
          Text("• IOS Development", style: GoogleFonts.poppins(fontSize: 13)),
          Container(
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text("Never expires", style: GoogleFonts.poppins(fontSize: 11)),
          )
        ]),

        const SizedBox(height: 12),

        // Previous Job Details
        _buildInfoCard([
          Text("Previous Job Details",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: primaryColor)),
          const SizedBox(height: 6),
          _buildJobHistory(
              "Snr. Flutter Developer", "1 yr Exp @ ABC 55 company", "Coimbatore", "2024-2025"),
          const Divider(),
          _buildJobHistory(
              "Jr. Flutter Developer", "2 yr Exp @ ABC 55 company", "Coimbatore", "2022-2024"),
        ]),

        const SizedBox(height: 12),
        _buildInfoCard([
          Text("Language Proficiency",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: primaryColor)),
          const SizedBox(height: 6),
          Text("English (Advanced)", style: GoogleFonts.poppins(fontSize: 13)),
          Text("Tamil", style: GoogleFonts.poppins(fontSize: 13)),
        ]),
      ],
    );
  }

  Widget _buildResumeTab() {
    return Center(
      child: Text("Resume will be available soon!",
          style: GoogleFonts.poppins(
              fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E5E5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[700]),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceRow(String title, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: primaryColor)),
          const SizedBox(height: 6),
          ...items.map((e) => Row(
            children: [
              const Icon(Icons.check, size: 16, color: Colors.black),
              const SizedBox(width: 6),
              Flexible(
                child: Text(e,
                    style: GoogleFonts.poppins(fontSize: 13),
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          )),
        ],
      ),
    );
  }

  Widget _buildTextRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: primaryColor)),
          const SizedBox(height: 4),
          Text(value,
              style: GoogleFonts.poppins(fontSize: 13),
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          const Icon(Icons.check, size: 16, color: Colors.black),
          const SizedBox(width: 6),
          Flexible(
            child: Text(text,
                style: GoogleFonts.poppins(fontSize: 13),
                overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }

  Widget _buildJobHistory(String role, String exp, String location, String years) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.circle, size: 8, color: Colors.grey),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(role,
                  style: GoogleFonts.poppins(
                      fontSize: 13, fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              Text(exp,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              Text(location,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(years,
              style: GoogleFonts.poppins(
                  fontSize: 12, fontWeight: FontWeight.w500, color: primaryColor)),
        )
      ],
    );
  }
}