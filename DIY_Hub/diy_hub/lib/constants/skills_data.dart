// lib/constants/skills_data.dart
// Mission list shown in the app.
//
// PROTOTYPE MODE: only Mission 1 (Emergency LED Lamp) is listed. The six labs
// still exist, so the other five show up as "Coming soon" with no missions.
// To add a mission later, create a file in lib/missions/ and add it to [all].
//
// The original 14 missions are not in this file any more. They are still in
// your git history (or your backup copy of the old skills_data.dart).

import '../missions/m01_led_lamp.dart';
import '../models/skill_model.dart';
import 'lab_names.dart';

class SkillsData {
  SkillsData._();

  static const String electronics = LabNames.electronics;
  static const String homeRepair = 'Home Repair';
  static const String woodcraft = 'Woodcraft';
  static const String cookingLab = 'Cooking Lab';
  static const String robotics = 'Robotics';
  static const String gardening = 'Gardening & Eco';

  static const List<String> allCategories = [
    electronics,
    homeRepair,
    woodcraft,
    cookingLab,
    robotics,
    gardening,
  ];

  static final List<SkillModel> all = [
    mission01LedLamp,
  ];

  static List<SkillModel> byCategory(String category) {
    return all.where((s) => s.category == category).toList();
  }
}
