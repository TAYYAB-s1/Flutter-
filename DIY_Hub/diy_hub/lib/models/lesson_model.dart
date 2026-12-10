// lib/models/lesson_model.dart
// Internal name stays "Lesson" — the UI displays these as "Episodes" / "Parts".

class LessonModel {
  final String id;
  final String title;
  final List<String> steps;
  final int order;

  /// Where this part starts and stops inside the mission's YouTube video,
  /// in seconds. Leave both null to play the whole video from the beginning.
  /// Example: videoStartSeconds: 80, videoEndSeconds: 120 means 1:20 to 2:00.
  final double? videoStartSeconds;
  final double? videoEndSeconds;

  const LessonModel({
    required this.id,
    required this.title,
    required this.steps,
    required this.order,
    this.videoStartSeconds,
    this.videoEndSeconds,
  });
}
