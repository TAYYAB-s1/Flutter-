// lib/constants/lab_names.dart
// The names of the topics (labs) missions belong to. They live in their own
// tiny file so mission files can use them without importing SkillsData
// (which imports the missions, and that would be a circular import).

class LabNames {
  LabNames._();

  static const String electronics = 'Electronics & Gadget Lab';
  static const String homeRepair = 'Home Repair';
  static const String woodcraft = 'Woodcraft';
  static const String cookingLab = 'Cooking Lab';
  static const String robotics = 'Robotics';
  static const String gardening = 'Gardening & Eco';
}
