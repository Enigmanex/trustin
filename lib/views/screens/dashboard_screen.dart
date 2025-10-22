import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:trustinn/controllers/home_controller.dart';

class DashboardScreen extends StatelessWidget {
  var revenue = 34200.obs;
  var occupancy = 78.obs;
  var upcomingStays = 12.obs;

  var bookings =
      [
        {"image": "https://i0.wp.com/picjumbo.com/wp-content/uploads/beautiful-fall-nature-scenery-free-image.jpeg?w=600&quality=80", "title": "Apartment Nile View", "guest": "John", "nights": 3, "price": 2500, "status": "Paid"},
      ].obs;

  var apartments =
      [
        {"image": "https://thumbs.dreamstime.com/front/img/landings/photos/288408911.jpg", "title": "Nile View", "location": "Cairo, Egypt", "price": 2500},
        {"image": "https://thumbs.dreamstime.com/front/img/landings/photos/288408911.jpg", "title": "Old Cairo Loft", "location": "Old Cairo, Egypt", "price": 1800},
      ].obs;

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
          const Padding(padding: EdgeInsets.all(16.0), child: Align(alignment: Alignment.centerLeft, child: Text("OverView", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)))),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Obx(
                () => SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_overviewBox("Revenue", "EGP ${revenue}", Colors.green), _overviewBox("Occupancy", "${occupancy}%", Colors.blue), _overviewBox("Upcoming stays", "${upcomingStays}", Colors.orange)]),
                      const SizedBox(height: 20),

                      // My Bookings
                      const Text("My Bookings", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      ...bookings.map((b) => _bookingCard(b)),

                      const SizedBox(height: 20),

                      // My Apartments
                      const Text("My Apartments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      ...apartments.map((a) => _apartmentCard(a)),

                      const SizedBox(height: 20),
                      // Add Apartment Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          child: const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text("Add Apartment", style: TextStyle(fontSize: 16, color: Colors.white))),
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
    );
  }

  Widget _overviewBox(String title, String value, Color color) {
    return Container(
      width: 100,
      height: 85,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(12), color: Colors.grey[100]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 12, color: Colors.black54)), const SizedBox(height: 4), Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black))]),
    );
  }

  Widget _bookingCard(Map b) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(b["image"], width: 60, height: 60, fit: BoxFit.cover)),
        title: Text(b["title"], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Guest: ${b["guest"]} • ${b["nights"]} nights"),
        trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text("EGP ${b["price"]}", style: const TextStyle(fontWeight: FontWeight.bold)), Text(b["status"], style: const TextStyle(color: Colors.green, fontSize: 12))]),
      ),
    );
  }

  Widget _apartmentCard(Map a) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(a["image"], width: 60, height: 60, fit: BoxFit.cover)),
        title: Text(a["title"], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(a["location"]),
        trailing: Text("EGP ${a["price"]}", style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
