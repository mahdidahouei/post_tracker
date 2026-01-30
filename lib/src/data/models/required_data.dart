class RequiredData {
  final String sessionId;
  final String bigIPServerPoolFarm126;
  final String viewState;
  final String viewStateGenerator;
  final String eventValidation;

  RequiredData({
    required this.sessionId,
    required this.bigIPServerPoolFarm126,
    required this.viewState,
    required this.viewStateGenerator,
    required this.eventValidation,
  });

  factory RequiredData.fromJson(Map<String, dynamic> json) {
    return RequiredData(
      sessionId: json['sessionId'] as String,
      bigIPServerPoolFarm126: json['bigIPServerPoolFarm126'] as String,
      viewState: json['viewState'] as String,
      viewStateGenerator: json['viewStateGenerator'] as String,
      eventValidation: json['eventValidation'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sessionId': sessionId,
      'bigIPServerPoolFarm126': bigIPServerPoolFarm126,
      'viewState': viewState,
      'viewStateGenerator': viewStateGenerator,
      'eventValidation': eventValidation,
    };
  }
}
