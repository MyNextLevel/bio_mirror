class Patient {
  final String id;
  final String firstname;
  final String lastname;
  final double height;
  final double weight;
  final String bloodPressure;
  final List<String> history;
  final String doctorAssign;

  Patient({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.height,
    required this.weight,
    required this.bloodPressure,
    this.history = const [],
    required this.doctorAssign,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstname': firstname,
      'lastname': lastname,
      'height': height,
      'weight': weight,
      'bloodPressure': bloodPressure,
      'history': history,
      'doctorAssign': doctorAssign,
    };
  }

  factory Patient.fromMap(Map<String, dynamic> map) {
    return Patient(
      id: map['id'] ?? '',
      firstname: map['firstname'] ?? '',
      lastname: map['lastname'] ?? '',
      height: (map['height'] ?? 0.0).toDouble(),
      weight: (map['weight'] ?? 0.0).toDouble(),
      bloodPressure: map['bloodPressure'] ?? '',
      history: List<String>.from(map['history'] ?? []),
      doctorAssign: map['doctorAssign'] ?? '',
    );
  }

  Patient copyWith({
    String? id,
    String? firstname,
    String? lastname,
    double? height,
    double? weight,
    String? bloodPressure,
    List<String>? history,
    String? doctorAssign,
  }) {
    return Patient(
      id: id ?? this.id,
      firstname: firstname ?? this.firstname,
      lastname: lastname ?? this.lastname,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      bloodPressure: bloodPressure ?? this.bloodPressure,
      history: history ?? this.history,
      doctorAssign: doctorAssign ?? this.doctorAssign,
    );
  }
}
