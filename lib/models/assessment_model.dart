class AssessmentAnswer {
  String? goal;
  String? gender;
  int? age;
  double? moodValue;
  double? stressLevel;

  AssessmentAnswer({
    this.goal,
    this.gender,
    this.age,
    this.moodValue,
    this.stressLevel,
  });

  Map<String, dynamic> toJson() => {
        "goal": goal,
        "gender": gender,
        "age": age,
        "mood": moodValue,
        "stress": stressLevel,
      };
}
