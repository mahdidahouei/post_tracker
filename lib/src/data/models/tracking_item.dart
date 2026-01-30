class TrackingItem {
  final String number;
  final String text;
  final String time;
  final String location;

  TrackingItem({
    required this.number,
    required this.text,
    required this.time,
    required this.location,
  });

  factory TrackingItem.fromJson(Map<String, dynamic> json) {
    return TrackingItem(
      number: json['number'],
      text: json['text'],
      time: json['time'],
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'text': text,
      'time': time,
      'location': location,
    };
  }
}
