import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'rec_saved_profile_details.dart';

class RecSavedProfile extends StatelessWidget {
  const RecSavedProfile({super.key});

  final List<Map<String, String>> profiles = const [
    {
      'name': 'Marvin McKinney',
      'location': 'Coimbatore',
      'role': 'Ui/Ux Designer',
      'experience': '2 Yr Exp',
      'education': 'UG',
      'expected': '25,000',
      'language': 'English (Advanced)',
      'status': 'Opened',
      'avatar': 'assets/demo1.png',
    },
    {
      'name': 'Robert Fox',
      'location': 'Coimbatore',
      'role': 'Ui/Ux Designer',
      'experience': '2 Yr Exp',
      'education': 'UG',
      'expected': '25,000',
      'language': 'English (Advanced)',
      'status': '',
      'avatar': 'assets/demo2.png',
    },
    {
      'name': 'Priscilla',
      'location': 'Coimbatore',
      'role': 'Ui/Ux Designer',
      'experience': '2 Yr Exp',
      'education': 'UG',
      'expected': '25,000',
      'language': 'English (Advanced)',
      'status': '',
      'avatar': 'assets/demo3.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Screen size for responsive scaling
    final size = MediaQuery.of(context).size;
    final width = size.width;
    // ignore: unused_local_variable
    final height = size.height;

    // Define relative sizes to scale UI elements
    double baseWidth = 375; // reference design width, example iPhone 11
    double scaleWidth(double w) => w * width / baseWidth;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF7B2B91),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
          iconSize: scaleWidth(24),
        ),
        title: Text(
          'Saved Profiles',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: scaleWidth(18),
            color: Colors.white,
          ),
        ),
        toolbarHeight: scaleWidth(56),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: scaleWidth(14), vertical: scaleWidth(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchBar(scaleWidth),
              SizedBox(height: scaleWidth(16)),
              _buildRolesRow(scaleWidth),
              SizedBox(height: scaleWidth(16)),
              ...profiles.map((profile) => _buildProfileCard(context, profile, scaleWidth)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(double Function(double) scaleWidth) {
    return Container(
      height: scaleWidth(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleWidth(5)),
        border: Border.all(color: const Color(0xFFAFAFAF)),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Enter Job Title/Role',
          hintStyle: GoogleFonts.poppins(
            color: const Color(0xFFAAAAAA),
            fontSize: scaleWidth(14),
          ),
          prefixIcon: Icon(Icons.search, color: const Color(0xFFAAAAAA), size: scaleWidth(20)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.only(top: scaleWidth(12)),
        ),
        style: GoogleFonts.poppins(fontSize: scaleWidth(14)),
      ),
    );
  }

  Widget _buildRolesRow(double Function(double) scaleWidth) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'All Roles',
          style: GoogleFonts.poppins(
            color: const Color(0xFF7B2B91),
            fontWeight: FontWeight.w600,
            fontSize: scaleWidth(14),
          ),
        ),
        Text(
          'Remove',
          style: GoogleFonts.poppins(
            color: const Color(0xFF797979),
            fontWeight: FontWeight.w400,
            fontSize: scaleWidth(13),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCard(BuildContext context, Map<String, String> profile, double Function(double) scaleWidth) {
    return Padding(
      padding: EdgeInsets.only(bottom: scaleWidth(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(scaleWidth(8)),
        onTap: () {
          // 👇 Navigate only when Marvin’s card is clicked
          if (profile['name'] == 'Marvin McKinney') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const RecSavedProfileDetails(),
              ),
            );
          }
        },
        child: Container(
           decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E5E5)),
        borderRadius: BorderRadius.circular(8),
      ),
          child: Card(
            elevation: 1,
            color: Colors.white,
            shadowColor: Colors.black12,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(scaleWidth(8)),
            ),
            
            child: Padding(
              padding: EdgeInsets.fromLTRB(scaleWidth(14), scaleWidth(14), scaleWidth(14), scaleWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: scaleWidth(22),
                        backgroundImage: AssetImage(profile['avatar']!),
                      ),
                      SizedBox(width: scaleWidth(12)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile['name'] ?? '',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: scaleWidth(14),
                                color: Colors.black,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: scaleWidth(4)),
                            Row(
                              children: [
                                Icon(Icons.location_on, size: scaleWidth(14), color: const Color(0xFF797979)),
                                SizedBox(width: scaleWidth(4)),
                                Flexible(
                                  child: Text(
                                    profile['location'] ?? '',
                                    style: GoogleFonts.poppins(
                                      fontSize: scaleWidth(13),
                                      color: const Color(0xFF797979),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: scaleWidth(12)),
                  Row(
                    children: [
                      Flexible(
                        flex: 3,
                        child: Text(
                          profile['role'] ?? '',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: scaleWidth(13),
                            color: const Color(0xFF712B91),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: scaleWidth(5)),
                      Container(width: 1, height: scaleWidth(16), color: const Color(0xFFE5E5E5)),
                      SizedBox(width: scaleWidth(5)),
                      Flexible(
                        flex: 1,
                        child: Text(
                          profile['experience'] ?? '',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: scaleWidth(13)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: scaleWidth(5)),
                      Container(width: 1, height: scaleWidth(16), color: const Color(0xFFE5E5E5)),
                      SizedBox(width: scaleWidth(5)),
                      Flexible(
                        flex: 1,
                        child: Text(
                          profile['education'] ?? '',
                          style: GoogleFonts.poppins(fontSize: scaleWidth(13), color: Colors.black),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: scaleWidth(12)),
                  Divider(color: const Color(0xFFE5E5E5), thickness: 2, height: 1),
                  SizedBox(height: scaleWidth(12)),
                  Row(
                    children: [
                      Text(
                        "Expected:",
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF7C7C7C),
                          fontSize: scaleWidth(13),
                        ),
                      ),
                      SizedBox(width: scaleWidth(6)),
                      Icon(Icons.currency_rupee, size: scaleWidth(16), color: const Color(0xFF7B2B91)),
                      SizedBox(width: scaleWidth(4)),
                      Flexible(
                        child: Text(
                          profile['expected'] ?? '',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: scaleWidth(13)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: scaleWidth(4)),
                      Text(
                        "/month",
                        style: GoogleFonts.poppins(fontSize: scaleWidth(13), color: const Color(0xFF7C7C7C)),
                      ),
                    ],
                  ),
                  SizedBox(height: scaleWidth(8)),
                  Row(
                    children: [
                      Text(
                        "Language:",
                        style: GoogleFonts.poppins(fontSize: scaleWidth(13), color: const Color(0xFF7C7C7C)),
                      ),
                      SizedBox(width: scaleWidth(6)),
                      Expanded(
                        child: Text(
                          profile['language'] ?? '',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: scaleWidth(13),
                            color: Colors.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if ((profile['status'] ?? '').isNotEmpty)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: scaleWidth(10), vertical: scaleWidth(4)),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CD964).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(scaleWidth(12)),
                          ),
                          child: Text(
                            profile['status']!,
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF4CD964),
                              fontWeight: FontWeight.w600,
                              fontSize: scaleWidth(12),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}