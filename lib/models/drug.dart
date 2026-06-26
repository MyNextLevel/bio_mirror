class Drug {
  final String id;
  final String name;
  final String type;
  final double weight;
  final String description;
  final String frequency;

  Drug({
    required this.id,
    required this.name,
    required this.type,
    required this.weight,
    required this.description,
    required this.frequency,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'weight': weight,
      'description': description,
      'frequency': frequency,
    };
  }

  factory Drug.fromMap(Map<String, dynamic> map) {
    return Drug(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      type: map['type'] ?? '',
      weight: (map['weight'] ?? 0.0).toDouble(),
      description: map['description'] ?? '',
      frequency: map['frequency'] ?? '',
    );
  }
}
