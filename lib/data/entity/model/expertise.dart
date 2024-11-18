import 'dart:convert';

class Expertise {
  final int expertiseId;
  final String expertiseTitle;
  final bool hasExpertise;
  int expertiseLevel;
  bool isChanged;

  Expertise({
    required this.expertiseId,
    required this.expertiseTitle,
    required this.hasExpertise,
    required this.expertiseLevel,
    this.isChanged = false,
  });

  factory Expertise.fromRawJson(String str) => Expertise.fromJson(json.decode(str));

  factory Expertise.fromJson(Map<String, dynamic> json) => Expertise(
        expertiseId: json["expertise_id"],
        expertiseTitle: json["expertise_title"],
        hasExpertise: json["has_expertise"],
        expertiseLevel: json["expertise_level"],
      );
}
