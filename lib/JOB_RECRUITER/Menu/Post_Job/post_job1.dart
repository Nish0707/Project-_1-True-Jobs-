import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:true_jobs/JOB_RECRUITER/Menu/Post_Job/post_job2.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  // Controllers
  final TextEditingController companyController =
      TextEditingController(text: "SMART GLOBAL SOLUTIONS");
  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController benefitsController = TextEditingController();

  // States
  List<String> selectedSkills = ["Ui/Ux Designer"];
  String? selectedSkill; // For dropdown selection
  String gender = "Male";
  bool physicallyChallenged = false;
  String conditionType = "";
  String affectedArea = "";
  String shift = "Night";
  String workMode = "";
  String jobType = "";

  // Available skills list
  final List<String> availableSkills = [
    "Ui/Ux Designer",
    "Ui Designer",
    "Designer",
    "Frontend Developer",
    "Backend Developer",
    "Full Stack Developer",
    "Mobile Developer",
    "Data Scientist",
    "DevOps Engineer",
    "QA Engineer"
  ];

  // Gender options
  final List<String> genderOptions = ["Male", "Female", "Transgender"];

  @override
  Widget build(BuildContext context) {
    const purpleColor = Color(0xFF772B88);
    const activeGreen = Color(0xFF19893F);

    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final isTablet = screenWidth > 600;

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
      body: Column(
        children: [
          // Step Progress Bar in Card with horizontal scroll
          Card(
            elevation: 2,
            margin: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(
                  vertical: 12, horizontal: isTablet ? 20 : 10),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _stepItem("1", "Job Details", true, activeGreen,
                        Colors.grey.shade400, Colors.grey, isTablet),
                    SizedBox(width: isTablet ? 40 : 30),
                    _stepItem("2", "Qualifications", false, activeGreen,
                        Colors.black, Colors.black, isTablet),
                    SizedBox(width: isTablet ? 40 : 30),
                    _stepItem("3", "Salary & Interview", false, activeGreen,
                        Colors.black, Colors.black, isTablet),
                    SizedBox(width: isTablet ? 40 : 30),
                    _stepItem("4", "Preview", false, activeGreen,
                        Colors.black, Colors.black, isTablet),
                  ],
                ),
              ),
            ),
          ),

          // Form body in Expanded to scroll if required
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(isTablet ? 30 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hiring For
                  _label("Hiring For", purpleColor, isTablet),
                  _inputBox("Company Name", companyController, isTablet),
                  const SizedBox(height: 16),

                  // Job Title
                  _label("Job Title/Role", purpleColor, isTablet),
                  _inputBox("eg. Civil Engineer", jobTitleController, isTablet),
                  const SizedBox(height: 16),

                  // Skills Dropdown
                  _label("Select Skills Required", purpleColor, isTablet),
                  _skillsDropdown(isTablet, purpleColor),
                  const SizedBox(height: 8),

                  // Selected Skills Display
                  if (selectedSkills.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: selectedSkills
                          .map((skill) => _selectedSkillChip(skill, purpleColor, isTablet))
                          .toList(),
                    ),
                  const SizedBox(height: 16),

                  // Looking for - Dropdown
                  _label("Looking for", purpleColor, isTablet),
                  _genderDropdown(isTablet, purpleColor),
                  const SizedBox(height: 16),

                  // Physically Challenged
                  _label("Job for Physically Challenged?", purpleColor, isTablet),
                  Row(
                    children: [
                      _yesNoButton("Yes", physicallyChallenged, purpleColor, () {
                        setState(() => physicallyChallenged = true);
                      }, isTablet),
                      const SizedBox(width: 12),
                      _yesNoButton("No", !physicallyChallenged, purpleColor, () {
                        setState(() => physicallyChallenged = false);
                      }, isTablet),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Condition Type - Show only if physically challenged is Yes
                  if (physicallyChallenged) ...[
                    _label("Condition Type", purpleColor, isTablet),
                    _conditionTypeDropdown(isTablet, purpleColor),
                    const SizedBox(height: 16),

                    _label("Affected Area", purpleColor, isTablet),
                    _affectedAreaDropdown(isTablet, purpleColor),
                    const SizedBox(height: 16),
                  ],

                  // Shift
                  _label("Shift", purpleColor, isTablet),
                  Wrap(
                    spacing: 10,
                    children: ["Day", "Night", "Rotational"]
                        .map((s) => _chip(s, purpleColor,
                        selected: shift == s,
                        onTap: () => setState(() => shift = s),
                        isTablet: isTablet))
                        .toList(),
                  ),
                  const SizedBox(height: 16),

                  // Work Mode
                  _label("Work Mode", purpleColor, isTablet),
                  Wrap(
                    spacing: 10,
                    children: ["In-Office", "Work From Home", "Hybrid", "Field Work"]
                        .map((mode) => _chip(mode, purpleColor,
                        selected: workMode == mode,
                        onTap: () => setState(() => workMode = mode),
                        isTablet: isTablet))
                        .toList(),
                  ),
                  const SizedBox(height: 12),

                  // Job Type
                  _label("Job Type", purpleColor, isTablet),
                  Wrap(
                    spacing: 10,
                    children: ["Full Time", "Part Time", "Internship"]
                        .map((type) => _chip(type, purpleColor,
                        selected: jobType == type,
                        onTap: () => setState(() => jobType = type),
                        isTablet: isTablet))
                        .toList(),
                  ),
                  const SizedBox(height: 16),

                  // Job Description
                  _label("Job Description", purpleColor, isTablet),
                  _textArea("Type here", descriptionController, isTablet),
                  const SizedBox(height: 16),

                  // Benefits
                  _label("Benefits (optional)", purpleColor, isTablet),
                  _textArea("Type here", benefitsController, isTablet),
                  SizedBox(height: isTablet ? 40 : 30),

                  // Next button
                  SizedBox(
                    width: double.infinity,
                    height: isTablet ? 55 : 50,
                    child: ElevatedButton(
                      onPressed: _saveAndContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: purpleColor,
                      ),
                      child: Text("Next",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: isTablet ? 18 : 16,
                              fontWeight: FontWeight.w500)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Skills Dropdown Widget
  Widget _skillsDropdown(bool isTablet, Color purpleColor) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(6),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedSkill,
          hint: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "Type here",
              style: TextStyle(
                fontSize: isTablet ? 16 : 14,
                color: Colors.grey.shade600,
              ),
            ),
          ),
          isExpanded: true,
          icon: Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: purpleColor),
          ),
          items: availableSkills
              .where((skill) => !selectedSkills.contains(skill))
              .map((skill) => DropdownMenuItem<String>(
            value: skill,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                skill,
                style: TextStyle(fontSize: isTablet ? 16 : 14),
              ),
            ),
          ))
              .toList(),
          onChanged: (String? newSkill) {
            if (newSkill != null && !selectedSkills.contains(newSkill)) {
              setState(() {
                selectedSkills.add(newSkill);
                selectedSkill = null; // Reset dropdown
              });
            }
          },
        ),
      ),
    );
  }

  // Gender Dropdown Widget
  Widget _genderDropdown(bool isTablet, Color purpleColor) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(6),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: gender,
          isExpanded: true,
          icon: Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: purpleColor),
          ),
          items: genderOptions
              .map((genderOption) => DropdownMenuItem<String>(
            value: genderOption,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                genderOption,
                style: TextStyle(fontSize: isTablet ? 16 : 14),
              ),
            ),
          ))
              .toList(),
          onChanged: (String? newGender) {
            if (newGender != null) {
              setState(() {
                gender = newGender;
              });
            }
          },
        ),
      ),
    );
  }

  // Condition Type Dropdown Widget
  Widget _conditionTypeDropdown(bool isTablet, Color purpleColor) {
    final conditionTypes = [
      "Select here",
      "Physical Disability",
      "Visual Impairment",
      "Hearing Impairment",
      "Speech Disability",
      "Intellectual Disability",
      "Multiple Disabilities"
    ];

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(6),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: conditionType.isEmpty ? "Select here" : conditionType,
          isExpanded: true,
          icon: Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: purpleColor),
          ),
          items: conditionTypes
              .map((condition) => DropdownMenuItem<String>(
            value: condition,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                condition,
                style: TextStyle(
                  fontSize: isTablet ? 16 : 14,
                  color: condition == "Select here" ? Colors.grey.shade600 : Colors.black,
                ),
              ),
            ),
          ))
              .toList(),
          onChanged: (String? newCondition) {
            if (newCondition != null && newCondition != "Select here") {
              setState(() {
                conditionType = newCondition;
              });
            }
          },
        ),
      ),
    );
  }

  // Affected Area Dropdown Widget
  Widget _affectedAreaDropdown(bool isTablet, Color purpleColor) {
    final affectedAreas = [
      "Select here",
      "Upper Limbs",
      "Lower Limbs",
      "Both Arms",
      "Both Legs",
      "Back/Spine",
      "Head/Neck",
      "Multiple Areas"
    ];

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(6),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: affectedArea.isEmpty ? "Select here" : affectedArea,
          isExpanded: true,
          icon: Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: purpleColor),
          ),
          items: affectedAreas
              .map((area) => DropdownMenuItem<String>(
            value: area,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                area,
                style: TextStyle(
                  fontSize: isTablet ? 16 : 14,
                  color: area == "Select here" ? Colors.grey.shade600 : Colors.black,
                ),
              ),
            ),
          ))
              .toList(),
          onChanged: (String? newArea) {
            if (newArea != null && newArea != "Select here") {
              setState(() {
                affectedArea = newArea;
              });
            }
          },
        ),
      ),
    );
  }

  // Selected Skill Chip Widget
  Widget _selectedSkillChip(String skill, Color purpleColor, bool isTablet) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 12 : 10, vertical: isTablet ? 6 : 4),
      decoration: BoxDecoration(
        color: purpleColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: purpleColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            skill,
            style: GoogleFonts.poppins(
              color: purpleColor,
              fontSize: isTablet ? 13 : 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 4),
          GestureDetector(
            onTap: () {
              setState(() {
                selectedSkills.remove(skill);
              });
            },
            child: Icon(
              Icons.close,
              size: isTablet ? 16 : 14,
              color: purpleColor,
            ),
          ),
        ],
      ),
    );
  }

  void _saveAndContinue() {
    final jobData = {
      "company": companyController.text,
      "title": jobTitleController.text,
      "skills": selectedSkills,
      "gender": gender,
      "physicallyChallenged": physicallyChallenged,
      "conditionType": conditionType,
      "affectedArea": affectedArea,
      "shift": shift,
      "workMode": workMode,
      "jobType": jobType,
      "description": descriptionController.text,
      "benefits": benefitsController.text,
    };

    print("Job Data: $jobData");

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const QualificationsScreen(),
      ),
    );
  }

  Widget _stepItem(String number, String label, bool active, Color activeColor,
      Color inactiveCircle, Color inactiveText, bool isTablet) {
    return Column(
      children: [
        Text(label,
            style: GoogleFonts.poppins(
                fontSize: isTablet ? 15 : 13,
                fontWeight: FontWeight.w500,
                color: active ? activeColor : inactiveText)),
        const SizedBox(height: 6),
        CircleAvatar(
          radius: isTablet ? 16 : 14,
          backgroundColor: active ? activeColor : inactiveCircle,
          child: Text(number,
              style: TextStyle(
                  color: Colors.white, fontSize: isTablet ? 14 : 12)),
        ),
      ],
    );
  }

  Widget _label(String text, Color purpleColor, bool isTablet) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Text(text,
          style: GoogleFonts.poppins(
              fontSize: isTablet ? 16 : 14,
              fontWeight: FontWeight.w500,
              color: purpleColor)),
    );
  }

  Widget _inputBox(
      String hint, TextEditingController controller, bool isTablet) {
    return TextField(
      controller: controller,
      style: TextStyle(fontSize: isTablet ? 16 : 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: isTablet ? 16 : 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }

  // Special chip for Shift with purple active background
  // ignore: unused_element
  Widget _shiftChip(String label, Color color,
      {bool selected = false,
        required VoidCallback onTap,
        required bool isTablet}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 18 : 14, vertical: isTablet ? 10 : 8),
          decoration: BoxDecoration(
            color: selected ? color : Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: selected ? color : Colors.grey, width: 1),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              color: selected ? Colors.white : Colors.black,
              fontSize: isTablet ? 15 : 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, Color color,
      {bool selected = false,
        required VoidCallback onTap,
        required bool isTablet}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 18 : 14, vertical: isTablet ? 10 : 8),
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

  Widget _yesNoButton(String text, bool selected, Color purpleColor,
      VoidCallback onTap, bool isTablet) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 24 : 20, vertical: isTablet ? 12 : 10),
        decoration: BoxDecoration(
          color: selected ? purpleColor : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(text,
            style: GoogleFonts.poppins(
                color: selected ? Colors.white : Colors.black,
                fontSize: isTablet ? 16 : 14)),
      ),
    );
  }

  Widget _textArea(
      String hint, TextEditingController controller, bool isTablet) {
    return TextField(
      controller: controller,
      maxLines: 3,
      style: TextStyle(fontSize: isTablet ? 16 : 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: isTablet ? 16 : 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}
