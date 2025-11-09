import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CompanyDetails extends StatefulWidget {
  const CompanyDetails({super.key});

  @override
  State<CompanyDetails> createState() => _CompanyDetailsState();
}

class _CompanyDetailsState extends State<CompanyDetails> {
  final purpleColor = const Color(0xFF7C329B);
  final greyBorder = const Color(0xFFE0E0E0);

  // Controllers for text fields
  final industryController = TextEditingController(text: "IT servicing & Consulting");
  final companySizeController = TextEditingController(text: "20 - 30 Members");
  final yearController = TextEditingController(text: "2017");
  final websiteController = TextEditingController(text: "https://smartglobalsolutions.in");
  final addressController = TextEditingController(text: "No 22 B, 9th Street, Sri Krishna Nagar, Irugur");
  final cityController = TextEditingController(text: "Coimbatore, Tamil Nadu");
  final pincodeController = TextEditingController(text: "641103");
  final whatWeDoController = TextEditingController(text: "At Smart Global Solutions, we specialize in delivering cutting-edge IT solutions that drive business growth and efficiency. Our expert team harnesses the power of technology and innovation to meet the unique needs of our clients.");

  @override
  Widget build(BuildContext context) {
    // Using MediaQuery to get screen size for responsiveness
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth > 600 ? 50.0 : 24.0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: purpleColor,
        leading: IconButton(
          icon: const Icon(Icons.close, size: 22, color: Colors.white),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(
          "Company Details",
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Industry/Domain
            Text(
              "Industry/domain:",
              style: GoogleFonts.poppins(fontSize: 12,  color:Color(0xFF7C329B),fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: industryController,
              decoration: InputDecoration(
                hintText: "Enter Industry/Domain",
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Company Size
            Text(
              "Company size",
              style: GoogleFonts.poppins(fontSize: 12, color:Color(0xFF7C329B),fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: companySizeController,
              decoration: InputDecoration(
                hintText: "Enter Company Size",
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Year of Establishment
            Text(
              "Year of establishment",
              style: GoogleFonts.poppins(fontSize: 12, color:Color(0xFF7C329B),fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: yearController,
              decoration: InputDecoration(
                hintText: "Enter Year",
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            // Website
            Text(
              "Website",
              style: GoogleFonts.poppins(fontSize: 12,  color:Color(0xFF7C329B),fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: websiteController,
              decoration: InputDecoration(
                hintText: "Enter Website",
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 16),

            // Address
            Text(
              "Address",
              style: GoogleFonts.poppins(fontSize: 12,  color:Color(0xFF7C329B),fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: addressController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Enter Company Address",
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // City & State
            Text(
              "City & State",
              style: GoogleFonts.poppins(fontSize: 12, color:Color(0xFF7C329B),fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: "Enter City and State",
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                suffix: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
            SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.location_on, color: Colors.white, size: 16),
                label: Text(
                  "Detect Location",
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 12),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: purpleColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Pincode
            Text(
              "Pincode",
              style: GoogleFonts.poppins(fontSize: 12,  color:Color(0xFF7C329B),fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: pincodeController,
              decoration: InputDecoration(
                hintText: "Enter Pincode",
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            // Company Logo
            Text(
              "Company Logo",
              style: GoogleFonts.poppins(fontSize: 12,  color:Color(0xFF7C329B),fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Container(
              width: 140,
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: greyBorder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Stack(
                children: [
                  Center(
                    // Placeholder for the company logo image
                    child: Icon(Icons.business, size: 50, color: Colors.grey.shade400),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.close_rounded, size: 20),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: purpleColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: Text(
                  "Upload Image",
                  style: GoogleFonts.poppins(
                    color: purpleColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // What We Do!
            Text(
              "What We Do!",
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: purpleColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    whatWeDoController.text,
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  _buildBulletPoint("Custom Software Development"),
                  _buildBulletPoint("Web & Mobile App Development"),
                  _buildBulletPoint("Cloud Solutions"),
                  _buildBulletPoint("IT Consulting & Support"),
                  _buildBulletPoint("Data analytics & AI"),
                ],
              ),
            ),
          ],
        ),
      ),
      // Fixed bottom button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              // Handle save changes logic here
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: purpleColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: Text(
              "Save changes",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline_rounded,
            color: Colors.black,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
