import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustinn/controllers/dropdown_controller.dart';
import 'package:trustinn/utils/app_textstyles.dart';
import 'package:trustinn/views/commonWidgets/custom-field.dart';
import 'package:trustinn/views/commonWidgets/custom_button.dart';
import 'package:trustinn/views/commonWidgets/custom_dropdown.dart';

class AddChallengeScreen extends StatefulWidget {
  AddChallengeScreen({super.key});

  @override
  State<AddChallengeScreen> createState() => _AddChallengeScreenState();
}

class _AddChallengeScreenState extends State<AddChallengeScreen> {
  RxInt selectedIndex = 0.obs;

  final selectedImage = Rx<File?>(null);
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();
  final TextEditingController challengeNameController = TextEditingController();
  final TextEditingController targetMatrixController = TextEditingController();
  final TextEditingController rewardController = TextEditingController();
  final TextEditingController motivationalMessageController = TextEditingController();
  final TextEditingController rulesController = TextEditingController();

  final DropdownController dropdownController = Get.put(DropdownController());
  GlobalKey<FormState> globalKey = GlobalKey();

  void nextStep() {
    if (selectedIndex.value < 2) {
      selectedIndex.value++;
    }
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: mediaQuerySize.height,
        width: mediaQuerySize.width,
        color: Colors.white,
        child: Obx(() {
          return Column(
            children: [
              const SizedBox(height: 50),
              Expanded(
                child:
                    selectedIndex.value == 0
                        ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.04),
                          child: SingleChildScrollView(
                            child: Form(
                              key: globalKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("create_challenge".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 28)),
                                  const SizedBox(height: 20),
                                  CustomField(validator: (value) => value!.isEmpty ? "please_fill_field".tr : null, text: "challenge_name".tr, controller: challengeNameController),
                                  CustomDropdown(items: dropdownController.challengeTypes, value: dropdownController.selectedChallenge.value, hint: "challenge_type".tr, onChanged: (val) => dropdownController.selectedChallenge.value = val!, labelBuilder: (item) => item, label: "challenge_type".tr),
                                  const SizedBox(height: 16),
                                  CustomField(validator: (value) => value!.isEmpty ? "please_fill_field".tr : null, keyboardType: TextInputType.number, text: "target_metric".tr, controller: targetMatrixController),
                                  const SizedBox(height: 16),
                                  CustomField(
                                    validator: (value) => value!.isEmpty ? "please_fill_field".tr : null,
                                    text: "start_date".tr,
                                    isSuffixIcon: true,
                                    controller: startDateController,
                                    suffixIcon: GestureDetector(
                                      onTap: () async {
                                        final pickedDate = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2100));
                                        if (pickedDate != null) {
                                          startDateController.text = "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                                        }
                                      },
                                      child: const Icon(Icons.calendar_today),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  CustomField(
                                    validator: (value) => value!.isEmpty ? "please_fill_field".tr : null,
                                    text: "end_date".tr,
                                    isSuffixIcon: true,
                                    controller: endDateController,
                                    suffixIcon: GestureDetector(
                                      onTap: () async {
                                        final pickedDate = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2100));
                                        if (pickedDate != null) {
                                          endDateController.text = "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                                        }
                                      },
                                      child: const Icon(Icons.calendar_today),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  CustomButton(
                                    textColor: Colors.white,
                                    name: "next".tr,
                                    onTap: () {
                                      if (globalKey.currentState!.validate()) {
                                        nextStep();
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        : selectedIndex.value == 1
                        ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.04),
                          child: SingleChildScrollView(
                            child: Form(
                              key: globalKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("rules_rewards".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 28)),
                                  const SizedBox(height: 20),
                                  CustomField(validator: (value) => value!.isEmpty ? "please_fill_field".tr : null, text: "rules".tr, maxLine: 3, controller: rulesController),
                                  const SizedBox(height: 10),
                                  CustomField(validator: (value) => value!.isEmpty ? "please_fill_field".tr : null, text: "reward".tr, keyboardType: TextInputType.number, controller: rewardController),
                                  const SizedBox(height: 10),
                                  CustomField(validator: (value) => value!.isEmpty ? "please_fill_field".tr : null, text: "motivational_message".tr, controller: motivationalMessageController),
                                  const SizedBox(height: 20),
                                  CustomButton(
                                    textColor: Colors.white,
                                    name: "next".tr,
                                    onTap: () {
                                      if (globalKey.currentState!.validate()) {
                                        nextStep();
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        : Padding(
                          padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.04),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("upload_media".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 28)),
                                const SizedBox(height: 20),
                                Obx(() {
                                  return SizedBox(
                                    child:
                                        selectedImage.value != null
                                            ? Image.file(selectedImage.value!)
                                            : GestureDetector(
                                              onTap: pickImage,
                                              child: Container(
                                                width: double.infinity,
                                                height: 100,
                                                decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)),
                                                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text('cover_image_video'.tr, style: const TextStyle(color: Colors.grey)), const SizedBox(height: 8), const Icon(Icons.camera_alt_outlined, color: Colors.grey)]),
                                              ),
                                            ),
                                  );
                                }),
                                const SizedBox(height: 20),
                                CustomButton(
                                  textColor: Colors.white,
                                  name: "next".tr,
                                  onTap: () {
                                    // Get.off(
                                    //   () => SubmitChallengeScreen(
                                    //     motivationalMessage: motivationalMessageController.text,
                                    //     reward: rewardController.text,
                                    //     rules: rulesController.text,
                                    //     startTime: startDateController.text,
                                    //     targetMatric: targetMatrixController.text,
                                    //     challengeName: challengeNameController.text,
                                    //     endDate: endDateController.text,
                                    //     mediaUrl: selectedImage.value?.path ?? "",
                                    //   ),
                                    // );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) => Container(margin: const EdgeInsets.all(4), width: 8, height: selectedIndex.value == index ? 20 : 12, decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: selectedIndex.value == index ? Colors.green : Colors.grey.shade300))),
              ),
              const SizedBox(height: 20),
            ],
          );
        }),
      ),
    );
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      selectedImage.value = File(picked.path);
      print("selected Image: ${selectedImage.value}");
    }
  }
}
