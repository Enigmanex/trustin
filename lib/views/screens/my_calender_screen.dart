import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustinn/controllers/home_controller.dart';
import 'package:trustinn/views/screens/home_screen.dart';

class CalendarPage extends StatelessWidget {
  final c = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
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
                    Expanded(child: const Text("My Calendar", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),
              SizedBox(height: 30),

              Expanded(
                child: Container(
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25))),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Available Status", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [const Text('You are “Available” for new jobs', style: TextStyle(color: Colors.black54)), Obx(() => Switch(value: c.available.value, activeColor: const Color(0xFF4CAF50), thumbColor: WidgetStatePropertyAll(Colors.white), onChanged: (v) => c.available.value = v))],
                        ),
                        const SizedBox(height: 20),

                        const Text("Week", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
                          child: const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Week 42 (Oct 1–7)", style: TextStyle(color: Colors.black87)), Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black54)]),
                        ),
                        const SizedBox(height: 20),

                        // Day selector
                        const Text("Day", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        Obx(
                          () => SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(7, (i) {
                                var days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                                bool selected = c.selectedDay.value == i;
                                return GestureDetector(
                                  onTap: () => c.selectedDay.value = i,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade300)),
                                    child: Column(children: [Text(days[i], style: TextStyle(color: selected ? Colors.black : Colors.black87, fontWeight: selected ? FontWeight.bold : FontWeight.normal)), selected ? Container(width: 25, height: 3, color: Colors.blue) : SizedBox()]),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(padding: const EdgeInsets.all(8.0), child: Row(children: [Text("From", style: TextStyle(fontWeight: FontWeight.bold)), Text("To", style: TextStyle(fontWeight: FontWeight.bold))], mainAxisAlignment: MainAxisAlignment.spaceBetween)),
                        // From / To Time
                        const SizedBox(height: 10),

                        Row(children: [Expanded(child: _buildTimePicker(context, c, "", c.fromTime)), const SizedBox(width: 16), Expanded(child: _buildTimePicker(context, c, "", c.toTime))]),
                        const SizedBox(height: 20),

                        // Repeat Checkbox
                        Obx(() => Row(children: [Checkbox(value: c.repeat.value, activeColor: const Color(0xFF4CAF50), onChanged: (v) => c.repeat.value = v!), const Text("Repeat this for all days of the week", style: TextStyle(color: Colors.black54))])),
                        const SizedBox(height: 30),

                        // Save Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4CAF50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 16)),
                            child: const Text("Save availability", style: TextStyle(fontSize: 16, color: Colors.white)),
                          ),
                        ),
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

  Widget _buildTimePicker(BuildContext context, HomeController c, String label, Rx<TimeOfDay> time) {
    return Obx(
      () => GestureDetector(
        onTap: () async {
          var picked = await showTimePicker(context: context, initialTime: time.value);
          if (picked != null) time.value = picked;
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(time.value.format(context), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold))]),
              const Icon(Icons.access_time, color: Colors.black45),
            ],
          ),
        ),
      ),
    );
  }
}
