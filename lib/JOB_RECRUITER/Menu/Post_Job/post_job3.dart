import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:true_jobs/JOB_RECRUITER/Menu/Post_Job/post_job4.dart';

class SalaryInterviewScreen extends StatefulWidget {
  const SalaryInterviewScreen({super.key});

  @override
  State<SalaryInterviewScreen> createState() => _SalaryInterviewScreenState();
}

class _SalaryInterviewScreenState extends State<SalaryInterviewScreen> {
  // Salary Type
  String salaryType = "Fixed + incentive";

  // Pay per
  String payPer = "Month";

  // Salary fields
  final TextEditingController minPayController = TextEditingController();
  final TextEditingController maxPayController = TextEditingController();
  final TextEditingController incentiveController = TextEditingController();

  // Interview details
  final TextEditingController pincodeController = TextEditingController(
    text: "641103",
  );
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController(
    text: "10:30",
  );
  final TextEditingController endTimeController = TextEditingController(
    text: "12:00",
  );
  String startTimeFormat = "AM";
  String endTimeFormat = "PM";

  // Contact preferences
  bool canCallDirectly = true;
  final TextEditingController phoneController = TextEditingController(
    text: "+91 9876543210",
  );
  bool canWhatsApp = true;
  final TextEditingController whatsappController = TextEditingController();

  // Walk-in interview
  bool isWalkInInterview = true;
  final TextEditingController addressController = TextEditingController(
    text: "No.22 B, 9th Street, Sri Krishna Nagar, Irugur",
  );
  final TextEditingController cityStateController = TextEditingController(
    text: "Coimbatore, Tamil Nadu",
  );

  // Screening questions
  List<ScreeningQuestion> questions = [
    ScreeningQuestion(
      id: 1,
      question: "Are you willing to relocate?",
      type: QuestionType.shortAnswer,
      options: [],
    ),
  ];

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
                      _stepConnector(Colors.grey.shade400, isTablet),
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
                    // Salary Type Section
                    _sectionLabel("Salary Type", purpleColor, isTablet),
                    Column(
                      children: [
                        Row(
                          children: [
                            _radioOption(
                              "Fixed",
                              salaryType,
                              (value) => setState(() => salaryType = value),
                              isTablet,
                            ),
                            _radioOption(
                              "Fixed + incentive",
                              salaryType,
                              (value) => setState(() => salaryType = value),
                              isTablet,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            _radioOption(
                              "Incentive only",
                              salaryType,
                              (value) => setState(() => salaryType = value),
                              isTablet,
                            ),

                            _radioOption(
                              "Unpaid",
                              salaryType,
                              (value) => setState(() => salaryType = value),
                              isTablet,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Pay per Section
                    _sectionLabel("Pay per", purpleColor, isTablet),
                    Row(
                      children: ["Hour", "Day", "Week", "Month"]
                          .map(
                            (period) => Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: _payPeriodChip(period, isTablet),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 20),

                    // Min Pay
                    _sectionLabel("Min. Pay ₹", purpleColor, isTablet),
                    _numberTextField(
                      minPayController,
                      "Enter Number",
                      isTablet,
                    ),
                    const SizedBox(height: 16),

                    // Max Pay
                    _sectionLabel("Max. Pay ₹", purpleColor, isTablet),
                    _numberTextField(
                      maxPayController,
                      "Enter Number",
                      isTablet,
                    ),
                    const SizedBox(height: 16),

                    // Incentive (show only if Fixed + incentive is selected)
                    if (salaryType == "Fixed + incentive") ...[
                      _sectionLabel(
                        "Incentive ₹ (per month)",
                        purpleColor,
                        isTablet,
                      ),
                      _numberTextField(
                        incentiveController,
                        "Enter Number",
                        isTablet,
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Pincode
                    _sectionLabel("Pincode", purpleColor, isTablet),
                    _textField(pincodeController, "", isTablet),
                    const SizedBox(height: 16),

                    // Interview Dates
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _sectionLabel(
                                "Interview Start Date",
                                purpleColor,
                                isTablet,
                              ),
                              _dateField(
                                startDateController,
                                "Select Date",
                                isTablet,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _sectionLabel("End Date", purpleColor, isTablet),
                              _dateField(
                                endDateController,
                                "Select Date",
                                isTablet,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Timing
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _sectionLabel(
                                "Timing From",
                                purpleColor,
                                isTablet,
                              ),
                              _timeField(
                                startTimeController,
                                startTimeFormat,
                                (format) =>
                                    setState(() => startTimeFormat = format),
                                isTablet,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _sectionLabel("To", purpleColor, isTablet),
                              _timeField(
                                endTimeController,
                                endTimeFormat,
                                (format) =>
                                    setState(() => endTimeFormat = format),
                                isTablet,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Can applicants call directly
                    _sectionLabel(
                      "Can applicants call you directly after applied the job?",
                      purpleColor,
                      isTablet,
                    ),
                    Row(
                      children: [
                        Radio<bool>(
                          value: true,
                          groupValue: canCallDirectly,
                          activeColor: purpleColor,
                          onChanged: (val) =>
                              setState(() => canCallDirectly = val!),
                        ),
                        Text(
                          "Yes",
                          style: TextStyle(fontSize: isTablet ? 16 : 14),
                        ),
                        const SizedBox(width: 20),
                        Radio<bool>(
                          value: false,
                          groupValue: canCallDirectly,
                          activeColor: purpleColor,
                          onChanged: (val) =>
                              setState(() => canCallDirectly = val!),
                        ),
                        Text(
                          "No",
                          style: TextStyle(fontSize: isTablet ? 16 : 14),
                        ),
                      ],
                    ),

                    // Phone number field
                    _phoneField(phoneController, isTablet),
                    const SizedBox(height: 20),

                    // WhatsApp
                    _sectionLabel(
                      "Can applicants WhatsApp you personally?",
                      purpleColor,
                      isTablet,
                    ),
                    Row(
                      children: [
                        Radio<bool>(
                          value: true,
                          groupValue: canWhatsApp,
                          activeColor: purpleColor,
                          onChanged: (val) =>
                              setState(() => canWhatsApp = val!),
                        ),
                        Text(
                          "Yes",
                          style: TextStyle(fontSize: isTablet ? 16 : 14),
                        ),
                        const SizedBox(width: 20),
                        Radio<bool>(
                          value: false,
                          groupValue: canWhatsApp,
                          activeColor: purpleColor,
                          onChanged: (val) =>
                              setState(() => canWhatsApp = val!),
                        ),
                        Text(
                          "No",
                          style: TextStyle(fontSize: isTablet ? 16 : 14),
                        ),
                      ],
                    ),

                    // WhatsApp number field
                    _whatsappField(whatsappController, isTablet),
                    const SizedBox(height: 20),

                    // Walk-in Interview
                    _sectionLabel(
                      "Is This Walk-in Interview?",
                      purpleColor,
                      isTablet,
                    ),
                    Row(
                      children: [
                        Radio<bool>(
                          value: true,
                          groupValue: isWalkInInterview,
                          activeColor: purpleColor,
                          onChanged: (val) =>
                              setState(() => isWalkInInterview = val!),
                        ),
                        Text(
                          "Yes",
                          style: TextStyle(fontSize: isTablet ? 16 : 14),
                        ),
                        const SizedBox(width: 20),
                        Radio<bool>(
                          value: false,
                          groupValue: isWalkInInterview,
                          activeColor: purpleColor,
                          onChanged: (val) =>
                              setState(() => isWalkInInterview = val!),
                        ),
                        Text(
                          "No, it's online interview",
                          style: TextStyle(fontSize: isTablet ? 16 : 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Walk-in Address (show only if walk-in is selected)
                    if (isWalkInInterview) ...[
                      _sectionLabel("Walk-in Address", purpleColor, isTablet),
                      _multilineTextField(addressController, "", isTablet),
                      const SizedBox(height: 16),

                      _sectionLabel("City & State", purpleColor, isTablet),
                      _textField(cityStateController, "", isTablet),
                      const SizedBox(height: 20),
                    ],

                    // Screening Questions
                    _sectionLabel(
                      "Create candidate screening questions for better filtering.",
                      purpleColor,
                      isTablet,
                    ),
                    const SizedBox(height: 10),

                    // Question type buttons
                    Row(
                      children: [
                        _questionTypeButton("Short answer", isTablet),
                        const SizedBox(width: 10),
                        _questionTypeButton("Drop down", isTablet),
                        const SizedBox(width: 10),
                        TextButton.icon(
                          onPressed: _addQuestion,
                          icon: Icon(
                            Icons.help_outline,
                            color: purpleColor,
                            size: 16,
                          ),
                          label: Text(
                            "Question",
                            style: TextStyle(
                              color: purpleColor,
                              fontSize: isTablet ? 14 : 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Questions list
                    ...questions.map((q) => _buildQuestionWidget(q, isTablet)),

                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: _addQuestion,
                      icon: Icon(Icons.add, color: purpleColor),
                      label: Text(
                        "Add options",
                        style: TextStyle(color: purpleColor),
                      ),
                    ),

                    SizedBox(height: isTablet ? 40 : 30),

                    // Next Button
                    SizedBox(
                      width: double.infinity,
                      height: isTablet ? 55 : 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const JobPreviewScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: purpleColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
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

  Widget _radioOption(
    String value,
    String groupValue,
    Function(String) onChanged,
    bool isTablet,
  ) {
    final purpleColor = const Color(0xFF772B88);
    return Row(
      children: [
        Radio<String>(
          value: value,
          groupValue: groupValue,
          activeColor: purpleColor,
          onChanged: (val) => onChanged(val!),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTablet ? 20 : 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _payPeriodChip(String period, bool isTablet) {
    final purpleColor = const Color(0xFF772B88);
    final isSelected = payPer == period;

    return GestureDetector(
      onTap: () => setState(() => payPer = period),
      child: Container(
        width: isTablet ? 100 : 80, // Fixed width
        height: isTablet ? 45 : 38, // Fixed height
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? purpleColor : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          period,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontSize: isTablet ? 16 : 14, // Font size styling
            fontWeight: FontWeight.w600, // Bold look
          ),
        ),
      ),
    );
  }

  // Widget _payPeriodChip(String period, bool isTablet) {
  //   final purpleColor = const Color(0xFF772B88);
  //   final isSelected = payPer == period;
  //
  //   return GestureDetector(
  //     onTap: () => setState(() => payPer = period),
  //     child: Container(
  //       padding: EdgeInsets.symmetric(
  //         horizontal: isTablet ? 20 : 16,
  //         vertical: isTablet ? 10 : 8,
  //       ),
  //       decoration: BoxDecoration(
  //         color: isSelected ? purpleColor : Colors.grey.shade200,
  //         borderRadius: BorderRadius.circular(30),
  //       ),
  //       child: Text(
  //         period,
  //         style: TextStyle(
  //           color: isSelected ? Colors.white : Colors.black,
  //           fontSize: isTablet ? 14 : 12,
  //           fontWeight: FontWeight.w500,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _numberTextField(
    TextEditingController controller,
    String hint,
    bool isTablet,
  ) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: TextStyle(fontSize: isTablet ? 16 : 14),
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );
  }

  Widget _textField(
    TextEditingController controller,
    String hint,
    bool isTablet,
  ) {
    return TextField(
      controller: controller,
      style: TextStyle(fontSize: isTablet ? 16 : 14),
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );
  }

  Widget _multilineTextField(
    TextEditingController controller,
    String hint,
    bool isTablet,
  ) {
    return TextField(
      controller: controller,
      maxLines: 3,
      style: TextStyle(fontSize: isTablet ? 16 : 14),
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );
  }

  Widget _dateField(
    TextEditingController controller,
    String hint,
    bool isTablet,
  ) {
    final purpleColor = const Color(0xFF772B88);
    return TextField(
      controller: controller,
      readOnly: true,
      style: TextStyle(fontSize: isTablet ? 16 : 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: purpleColor),
        suffixIcon: Icon(Icons.calendar_today, color: purpleColor),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (date != null) {
          controller.text = "${date.day}/${date.month}/${date.year}";
        }
      },
    );
  }

  Widget _timeField(
    TextEditingController controller,
    String format,
    Function(String) onFormatChange,
    bool isTablet,
  ) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: TextField(
            controller: controller,
            style: TextStyle(fontSize: isTablet ? 16 : 14),
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(6),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: format,
              items: ["AM", "PM"].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: TextStyle(fontSize: isTablet ? 14 : 12),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) onFormatChange(newValue);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _phoneField(TextEditingController controller, bool isTablet) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.phone,
      style: TextStyle(fontSize: isTablet ? 16 : 14),
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.phone),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );
  }

  Widget _whatsappField(TextEditingController controller, bool isTablet) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.phone,
      style: TextStyle(fontSize: isTablet ? 16 : 14),
      decoration: InputDecoration(
        prefixIcon: Image.asset(
          'assets/whatsapp_icon.png',
          width: 20,
          height: 20,
        ), // You can replace with WhatsApp icon
        hintText: "Enter WhatsApp Number",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );
  }

  Widget _questionTypeButton(String text, bool isTablet) {
    final purpleColor = const Color(0xFF772B88);
    return OutlinedButton(
      onPressed: () {
        // Handle question type selection
      },
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: purpleColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(
        text,
        style: TextStyle(color: purpleColor, fontSize: isTablet ? 14 : 12),
      ),
    );
  }

  Widget _buildQuestionWidget(ScreeningQuestion question, bool isTablet) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Q.${question.id}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isTablet ? 16 : 14,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: question.question,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => _removeQuestion(question.id),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            if (question.type == QuestionType.dropdown) ...[
              const SizedBox(height: 12),
              ...question.options.map(
                (option) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText:
                                "Option ${question.options.indexOf(option) + 1}",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => _removeOption(question.id, option),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _addQuestion() {
    setState(() {
      questions.add(
        ScreeningQuestion(
          id: questions.length + 1,
          question: "Type here",
          type: QuestionType.shortAnswer,
          options: [],
        ),
      );
    });
  }

  void _removeQuestion(int id) {
    setState(() {
      questions.removeWhere((q) => q.id == id);
    });
  }

  void _removeOption(int questionId, String option) {
    setState(() {
      final question = questions.firstWhere((q) => q.id == questionId);
      question.options.remove(option);
    });
  }

  // ignore: unused_element
  void _saveAndContinue() {
    final data = {
      "salaryType": salaryType,
      "payPer": payPer,
      "minPay": minPayController.text,
      "maxPay": maxPayController.text,
      "incentive": incentiveController.text,
      "pincode": pincodeController.text,
      "startDate": startDateController.text,
      "endDate": endDateController.text,
      "startTime": "${startTimeController.text} $startTimeFormat",
      "endTime": "${endTimeController.text} $endTimeFormat",
      "canCallDirectly": canCallDirectly,
      "phone": phoneController.text,
      "canWhatsApp": canWhatsApp,
      "whatsapp": whatsappController.text,
      "isWalkInInterview": isWalkInInterview,
      "address": addressController.text,
      "cityState": cityStateController.text,
      "questions": questions
          .map(
            (q) => {
              "id": q.id,
              "question": q.question,
              "type": q.type.toString(),
              "options": q.options,
            },
          )
          .toList(),
    };
    print("Salary & Interview Data: $data");
    // Navigate to next screen
  }
}

class ScreeningQuestion {
  final int id;
  final String question;
  final QuestionType type;
  final List<String> options;

  ScreeningQuestion({
    required this.id,
    required this.question,
    required this.type,
    required this.options,
  });
}

enum QuestionType { shortAnswer, dropdown }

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
