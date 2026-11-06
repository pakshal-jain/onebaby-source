class Reminder {
  final String? id;
  final String title;
  final String? note;
  final DateTime time;
  final String? repeat;
  final String? repeatInterval;
  final bool active;

  Reminder({
    this.id,
    required this.title,
    this.note,
    required this.time,
    this.repeat ,
    this.repeatInterval,
    this.active = true,
  });

  factory Reminder.fromJson(Map<String, dynamic> j) => Reminder(
        id: j['_id'] ?? j['id'],
        title: j['title'] ?? '',
        note: j['note'],
        time: DateTime.tryParse(j['time'] ?? '') ?? DateTime.now(),
        repeat: j['repeat'] ?? false,
        repeatInterval: j['repeatInterval'],
        active: j['active'] ?? true,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'note': note,
        'time': time.toIso8601String(),
        'repeat': repeat,
        'repeatInterval': repeatInterval,
        'active': active,
      };

  Reminder copyWith({bool? active}) => Reminder(
        id: id,
        title: title,
        note: note,
        time: time,
        repeat: repeat,
        repeatInterval: repeatInterval,
        active: active ?? this.active,
      );
}
