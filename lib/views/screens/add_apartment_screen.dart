import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddAPartmentScreen extends StatelessWidget {
  final nameCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final roomsCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  var pickedImage = Rxn<File>();

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) pickedImage.value = File(picked.path);
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    InputDecoration fieldDecoration(String hint) =>
        InputDecoration(hintText: hint, filled: true, fillColor: Colors.teal.withOpacity(0.05), contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none));
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Container(
          color: const Color(0xFF4CAF50),
          child: Column(
            children: [
              SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Align(alignment: Alignment.centerLeft, child: const Icon(Icons.arrow_back, color: Colors.white))),
                    const SizedBox(width: 10),
                    Expanded(flex: 2, child: const Text("Add Apartment", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),

              SizedBox(height: 30),
              Expanded(
                child: Container(
                  width: mediaQuerySize.width,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 13.0, vertical: 15),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('Apartment Name'),
                          TextField(controller: nameCtrl, decoration: fieldDecoration("e.g., Nile View Apartment")),
                          const SizedBox(height: 12),

                          _label('Address'),
                          TextField(controller: addressCtrl, decoration: fieldDecoration("e.g., Corniche, Cairo")),
                          const SizedBox(height: 12),

                          _label('Number of Rooms'),
                          TextField(controller: roomsCtrl, keyboardType: TextInputType.number, decoration: fieldDecoration("e.g., 3")),
                          const SizedBox(height: 12),

                          _label('Monthly Price (EGP)'),
                          TextField(controller: priceCtrl, keyboardType: TextInputType.number, decoration: fieldDecoration("e.g., 2500")),
                          const SizedBox(height: 12),

                          _label('Description'),
                          TextField(controller: descCtrl, maxLines: 4, decoration: fieldDecoration("")),
                          const SizedBox(height: 16),

                          _label('Upload Images'),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: pickImage,
                            child: Obx(
                              () => Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade400, style: BorderStyle.solid), borderRadius: BorderRadius.circular(12), color: Colors.white),
                                child:
                                    pickedImage.value == null
                                        ? Column(children: const [Icon(Icons.cloud_upload_outlined, size: 30, color: Colors.grey), SizedBox(height: 6), Text("Choose Files | No file chosen", style: TextStyle(color: Colors.grey))])
                                        : ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.file(pickedImage.value!, height: 120, fit: BoxFit.cover)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => Get.snackbar('Success', 'Apartment Added'),
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                              child: const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text("Save Apartment", style: TextStyle(fontSize: 16, color: Colors.white))),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)));

  Widget _buildItem(IconData icon, String title) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(padding: EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: Colors.blueGrey)),
        title: Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
        trailing: Icon(Icons.chevron_right, color: Colors.grey[600]),
        onTap: () {},
      ),
    );
  }
}
