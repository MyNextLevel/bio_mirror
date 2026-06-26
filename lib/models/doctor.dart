class Doctor {
  final String id;
  final String firstname;
  final String lastname;
  final String speciality;
  final String image;
  final List<String> patientList;
  final String phone;
  final String password;

  Doctor({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.speciality,
    required this.image,
    required this.patientList,
    required this.phone,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstname': firstname,
      'lastname': lastname,
      'speciality': speciality,
      'image': image,
      'patient_list': patientList,
      'phone': phone,
      'password': password,
    };
  }

  factory Doctor.fromMap(Map<String, dynamic> map) {
    return Doctor(
      id: map['id'] ?? '',
      firstname: map['firstname'] ?? '',
      lastname: map['lastname'] ?? '',
      speciality: map['speciality'] ?? '',
      image: map['image'] ?? '',
      patientList: List<String>.from(map['patient_list'] ?? []),
      phone: map['phone'] ?? '',
      password: map['password'] ?? '',
    );
  }
}
