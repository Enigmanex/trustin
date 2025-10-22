import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustinn/controllers/home_controller.dart';

class EarningScreen extends StatelessWidget {
  final c = Get.put(HomeController());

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
                    Expanded(child: const Text("Earning", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),
              SizedBox(height: 30),

              Expanded(
                child: Container(
                  width: mediaQuerySize.width,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25))),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        SizedBox(height: 10),
                        Container(
                          width: mediaQuerySize.width,
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.grey.shade100),
                          child: Obx(() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Revenue', style: TextStyle(color: Colors.grey[600], fontSize: 14)), SizedBox(height: 4), Text('EGP ${c.revenue}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600))])),
                        ),
                        SizedBox(height: 24),
                        Text('Job Completed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        SizedBox(height: 12),

                        Column(
                          children: List.generate(c.earningJobsAddress.length, (index) {
                            return Container(
                              margin: EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))]),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(c.earningJobstitle[index], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                                      SizedBox(height: 4),
                                      Text(c.earningJobsSubtitle[index], style: TextStyle(fontSize: 14, color: Colors.grey[700])),
                                      SizedBox(height: 4),
                                      Row(children: [Icon(Icons.location_on, color: Colors.orange, size: 16), SizedBox(width: 4), Text(c.earningJobsAddress[index], style: TextStyle(fontSize: 13, color: Colors.grey[600]))]),
                                    ],
                                  ),
                                  Text('EGP ${c.earningJobsPrice[index]}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.orange)),
                                ],
                              ),
                            );
                          }),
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
}
