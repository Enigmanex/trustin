import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  var name = "Mentisa Johnn".obs;
  var rating = 4.8.obs;
  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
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
                    Expanded(child: const Text("Profile", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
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
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(radius: 28, backgroundImage: NetworkImage("https://plus.unsplash.com/premium_photo-1664474619075-644dd191935f?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aW1hZ2V8ZW58MHx8MHx8fDA%3D&fm=jpg&q=60&w=3000")),
                            SizedBox(width: 12),
                            Obx(() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name.value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)), SizedBox(height: 4), Text("Rating: ${rating}/5", style: TextStyle(color: Colors.grey[600], fontSize: 14))])),
                          ],
                        ),

                        SizedBox(height: 24),
                        _buildItem(Icons.language, "Language"),
                        _buildItem(Icons.whatshot, "Support via WhatsApp"),
                        _buildItem(Icons.logout, "Logout"),
                      ],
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
