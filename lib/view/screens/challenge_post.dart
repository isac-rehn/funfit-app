import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/challanges_controller.dart';
import 'package:get/get.dart';
import 'package:funfit_app/controllers/getxControllers/tab_controller.dart';
import 'package:funfit_app/view/widgets/appbar/custom_appbar.dart';

class ChallengePost extends StatelessWidget {
  ChallengePost({super.key});

  final ChallengeController controller = Get.put(ChallengeController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(
              title: "Add Challenge",
            ),
            Expanded(
              child: Container(
                width: width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.08),
                    topRight: Radius.circular(width * 0.08),
                  ),
                ),
                child: GetBuilder<TabControllerX>(
                  builder: (_) {
                    return SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05, vertical: height * 0.02),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTextField("Challenge Name",
                              controller: controller.titleController),
                          SizedBox(height: height * 0.025),
                          _buildDropdownField(
                            hint: "Select Category",
                            value: controller.selectedCategory,
                            items: const [
                              DropdownMenuItem(
                                value: "Fitness",
                                child: Text("Fitness"),
                              ),
                              DropdownMenuItem(
                                value: "Diet",
                                child: Text("Diet"),
                              ),
                            ],
                            onChanged: (value) =>
                                controller.setCategory(value!),
                          ),
                          SizedBox(height: height * 0.025),
                          _buildDropdownField(
                            hint: "Fitness Level",
                            value: controller.selectedLevel,
                            items: const [
                              DropdownMenuItem(
                                  value: "Beginner", child: Text("Beginner")),
                              DropdownMenuItem(
                                  value: "Intermediate",
                                  child: Text("Intermediate")),
                              DropdownMenuItem(
                                  value: "Advanced", child: Text("Advanced")),
                            ],
                            onChanged: (value) => controller.setLevel(value!),
                          ),
                          SizedBox(height: height * 0.05),
                          _buildTextField("Description",
                              maxLines: 4,
                              controller: controller.descriptionController),
                          SizedBox(height: height * 0.05),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                controller.postChallenge();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                padding: EdgeInsets.symmetric(
                                    vertical: height * 0.02),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                "Post",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint,
      {int maxLines = 1, required TextEditingController controller}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(
        color: Color(0xFF8991A0),
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF8991A0),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFF8991A0),
            width: 1.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFF8991A0),
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFF8991A0),
            width: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String hint,
    required List<DropdownMenuItem<String>> items,
    required String? value,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonHideUnderline(
      child: DropdownButtonFormField<String>(
        value: value,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Colors.grey, // 🟢 Better visibility
            fontSize: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Color(0xFF8991A0),
              width: 1.0,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Colors.black,
              width: 1.5,
            ),
          ),
        ),
        dropdownColor: Colors.white,
        items: items,
        style: const TextStyle(
          color: Colors.black, // 🟢 Selected item text color
        ),
      ),
    );
  }
}
