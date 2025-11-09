import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:true_jobs/JOB_RECRUITER/Menu/Post_Job/post_job3.dart';

class QualificationsScreen extends StatefulWidget {
  const QualificationsScreen({super.key});

  @override
  State<QualificationsScreen> createState() => _QualificationsScreenState();
}

class _QualificationsScreenState extends State<QualificationsScreen> {
  // Education options
  final List<String> educationLevels = [
    "Below 10th",
    "10th",
    "12th",
    "Diploma",
    "ITI",
    "UG",
    "PG",
  ];
  String selectedEducation = "UG";

  // English Proficiency
  String englishProficiency = "Basic";

  // Languages
  final List<String> languageSuggestions = [
    "Tamil",
    "Malayalam",
    "Hindi",
    "Japanese",
    "English",
    "Telugu",
  ];
  List<String> selectedLanguages = ["Tamil", "Malayalam", "Hindi", "Japanese"];
  final TextEditingController languageController = TextEditingController();

  // Hiring type
  String hiringType = "Experienced";

  // Experience
  String experienceMode = "Year";
  String experienceMin = "";
  String experienceMax = "";

  // Age
  String ageMin = "18";
  String ageMax = "";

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
                      _stepItem(
                        "1",
                        "Job Details",
                        true,
                        activeGreen,
                        Colors.grey.shade400,
                        Colors.black,
                        isTablet,
                      ),

                      Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: SizedBox(
                          width: isTablet ? 40 : 30,
                          height: 2,
                          child: CustomPaint(
                            painter: UnderscoreLinePainter(
                              color: activeGreen,
                              segmentWidth: 6,
                              spacing: 5,
                            ),
                          ),
                        ),
                      ),

                      _stepItem(
                        "2",
                        "Qualifications",
                        true,
                        activeGreen,
                        Colors.grey.shade400,
                        Colors.black,
                        isTablet,
                      ),

                      Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: SizedBox(
                          width: isTablet ? 40 : 30,
                          height: 2,
                          // child: CustomPaint(
                          //   painter: UnderscoreLinePainter(
                          //     color: Colors.grey.shade400,
                          //     segmentWidth: 6,
                          //     spacing: 5,
                          //   ),
                          // ),
                        ),
                      ),

                      _stepItem(
                        "3",
                        "Salary & Interview",
                        false,
                        activeGreen,
                        Colors.black,
                        Colors.black,
                        isTablet,
                      ),

                      Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: SizedBox(
                          width: isTablet ? 40 : 30,
                          height: 2,
                          // child: CustomPaint(
                          //   painter: UnderscoreLinePainter(
                          //     color: Colors.grey.shade400,
                          //     segmentWidth: 6,
                          //     spacing: 5,
                          //   ),
                          // ),
                        ),
                      ),

                      _stepItem(
                        "4",
                        "Preview",
                        false,
                        activeGreen,
                        Colors.black,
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
                    _sectionLabel("Education", purpleColor, isTablet),
                    Wrap(
                      spacing: 10,
                      children: educationLevels
                          .map(
                            (level) => _chip(
                              level,
                              purpleColor,
                              selected: selectedEducation == level,
                              onTap: () {
                                setState(() => selectedEducation = level);
                              },
                              isTablet: isTablet,
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),

                    _sectionLabel("English Proficiency", purpleColor, isTablet),
                    Row(
                      children: ["Basic", "Inter Mediate", "Advanced"]
                          .map(
                            (p) => Row(
                              children: [
                                Radio<String>(
                                  value: p,
                                  groupValue: englishProficiency,
                                  activeColor: purpleColor,
                                  onChanged: (val) => setState(
                                    () => englishProficiency = val ?? "Basic",
                                  ),
                                ),
                                Text(
                                  p,
                                  style: TextStyle(
                                    fontSize: isTablet ? 16 : 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),

                    _sectionLabel(
                      "Additional Languages",
                      purpleColor,
                      isTablet,
                    ),
                    TextField(
                      controller: languageController,
                      style: TextStyle(fontSize: isTablet ? 16 : 14),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: "Search Here",
                        hintStyle: TextStyle(fontSize: isTablet ? 16 : 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(80),
                        ),
                      ),
                      onSubmitted: (val) {
                        if (val.trim().isNotEmpty &&
                            !selectedLanguages.contains(val.trim())) {
                          setState(() {
                            selectedLanguages.add(val.trim());
                            languageController.clear();
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: selectedLanguages
                          .map(
                            (lang) => Chip(
                              label: Text(
                                lang,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: purpleColor,
                                ),
                              ),
                              backgroundColor: Colors.purple.shade50,
                              deleteIcon: Icon(Icons.close, color: purpleColor),
                              onDeleted: () {
                                setState(() => selectedLanguages.remove(lang));
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                                side: BorderSide(color: purpleColor),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 16),

                    _sectionLabel("Hiring For", purpleColor, isTablet),
                    Row(
                      children: ["Experienced", "Freshers"]
                          .map(
                            (type) => Row(
                              children: [
                                Radio<String>(
                                  value: type,
                                  groupValue: hiringType,
                                  activeColor: purpleColor,
                                  onChanged: (val) =>
                                      setState(() => hiringType = val!),
                                ),
                                Text(
                                  type,
                                  style: TextStyle(
                                    fontSize: isTablet ? 16 : 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(width: 16),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 16),

                    _sectionLabel("Experience Required", purpleColor, isTablet),
                    Row(
                      children: [
                        _modeChip("Month"),
                        const SizedBox(width: 10),
                        _modeChip("Year"),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            style: TextStyle(fontSize: isTablet ? 16 : 14),
                            decoration: InputDecoration(
                              labelText: "Minimum",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            onChanged: (val) =>
                                setState(() => experienceMin = val),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            style: TextStyle(fontSize: isTablet ? 16 : 14),
                            decoration: InputDecoration(
                              labelText: "Maximum",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            onChanged: (val) =>
                                setState(() => experienceMax = val),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    _sectionLabel("Age", purpleColor, isTablet),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            style: TextStyle(fontSize: isTablet ? 16 : 14),
                            decoration: InputDecoration(
                              labelText: "18",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            style: TextStyle(fontSize: isTablet ? 16 : 14),
                            decoration: InputDecoration(
                              labelText: "Maximum",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            onChanged: (val) => setState(() => ageMax = val),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.error_outline),
                        const SizedBox(width: 6),
                        Text(
                          "Minimum age must be above 18",
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isTablet ? 40 : 30),

                    SizedBox(
                      width: double.infinity,
                      height: isTablet ? 55 : 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SalaryInterviewScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: purpleColor,
                        ),
                        child: Text(
                          "Next",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isTablet ? 18 : 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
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

  // ignore: unused_element
  void _saveAndContinue() {
    final data = {
      "education": selectedEducation,
      "english": englishProficiency,
      "languages": selectedLanguages,
      "hiringType": hiringType,
      "experienceMode": experienceMode,
      "experienceMin": experienceMin,
      "experienceMax": experienceMax,
      "ageMin": ageMin,
      "ageMax": ageMax,
    };
    print("Qualifications Data: $data");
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

  Widget _sectionLabel(String text, Color purple, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: isTablet ? 16 : 14,
          fontWeight: FontWeight.w500,
          color: purple,
        ),
      ),
    );
  }

  Widget _chip(
    String label,
    Color color, {
    bool selected = false,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 18 : 14,
            vertical: isTablet ? 10 : 8,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: selected ? color : Colors.grey, width: 1),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              color: selected ? color : Colors.black,
              fontSize: isTablet ? 15 : 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _modeChip(String mode) {
    final activeGreen = const Color(0xFF19893F);
    return InkWell(
      onTap: () => setState(() => experienceMode = mode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: experienceMode == mode ? activeGreen : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          mode,
          style: TextStyle(
            color: experienceMode == mode ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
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
