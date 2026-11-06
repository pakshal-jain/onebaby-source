class TrackerEntry {
  final String? id;
  final String type;
  final DateTime timestamp;
  final Map<String, dynamic> data;

  TrackerEntry({
    this.id,
    required this.type,
    required this.timestamp,
    required this.data,
  });

  factory TrackerEntry.fromJson(Map<String, dynamic> j) => TrackerEntry(
        id: (j['_id'] ?? j['id'])?.toString(),
        type: (j['type'] ?? '') as String,
        timestamp: _parseTs(j),
        data: _parsePayload(j),
      );

  static DateTime _parseTs(Map<String, dynamic> j) {
    final ts = j['ts'];
    if (ts is num) return DateTime.fromMillisecondsSinceEpoch(ts.toInt());
    final s = j['timestamp'] ?? j['createdAt'];
    if (s is String) {
      return DateTime.tryParse(s) ?? DateTime.now();
    }
    return DateTime.now();
  }

  static Map<String, dynamic> _parsePayload(Map<String, dynamic> j) {
    final p = j['payload'];
    if (p is Map) return Map<String, dynamic>.from(p);
    final d = j['data'];
    if (d is Map) return Map<String, dynamic>.from(d);
    return <String, dynamic>{};
  }

  Map<String, dynamic> toJson() => {
        'type': type,
        'ts': timestamp.millisecondsSinceEpoch,
        'payload': data,
      };
}
