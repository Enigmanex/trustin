import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:trustinn/controllers/home_controller.dart';

class HomePage extends StatelessWidget {
  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          Container(
            color: const Color(0xFF4CAF50),
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text("Welcome\nKairala!", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    const Spacer(),
                    CircleAvatar(backgroundImage: NetworkImage("https://i.pravatar.cc/100"), radius: 18),
                    const SizedBox(width: 10),
                    const Icon(Icons.notifications_none, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: const Icon(Icons.search),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ],
            ),
          ),
          const Padding(padding: EdgeInsets.all(16.0), child: Align(alignment: Alignment.centerLeft, child: Text("Available Jobs", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)))),
          Expanded(
            child: Obx(
              () => ListView.builder(
                itemCount: controller.jobs.length,
                itemBuilder: (_, i) {
                  var job = controller.jobs[i];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(job["title"]!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text(job["price"]!, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.w600))]),
                        const SizedBox(height: 4),
                        Text(job["place"]!, style: const TextStyle(color: Colors.black54)),
                        Row(children: [const Icon(Icons.location_on, color: Colors.orange, size: 16), const SizedBox(width: 4), Text(job["location"]!, style: const TextStyle(color: Colors.black54))]),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4CAF50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))), child: const Text("Apply"))),
                            const SizedBox(width: 10),
                            Expanded(
                              child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFF4CAF50)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))), child: const Text("Decline", style: TextStyle(color: Color(0xFF4CAF50)))),
                            ),
                          ],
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
    );
  }
}
