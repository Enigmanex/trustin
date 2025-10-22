import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HomeController extends GetxController {
  var available = true.obs;
  var selectedDay = 0.obs;
  var repeat = false.obs;
  var fromTime = TimeOfDay(hour: 9, minute: 30).obs;
  var toTime = TimeOfDay(hour: 18, minute: 30).obs;
  var jobs =
      [
        {"title": "Cleaning", "place": "Nile View Apartment", "location": "Corniche, Cairo", "price": "EGP 2,500"},
        {"title": "Laundry", "place": "Old Cairo Loft", "location": "Corniche, Cairo", "price": "EGP 2,500"},
        {"title": "Cleaning", "place": "Nile View Apartment", "location": "Corniche, Cairo", "price": "EGP 2,500"},
      ].obs;

  var revenue = 34200.obs;
  var earningJobstitle = ['Cleaning', 'Nile View Apartment', "Corniche, Cairo", "2500"].obs;
  var earningJobsSubtitle = ['Multan', 'Islamabad', "Karachi", "Lahore"].obs;

  var earningJobsAddress = ['Multan', 'Islamabad', "Karachi", "Lahore"].obs;
  var earningJobsPrice = ['3420', '8837', "2322", "2500"].obs;
}
