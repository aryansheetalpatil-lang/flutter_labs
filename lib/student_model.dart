class Student {
  String name;
  int attendance;

  Student({required this.name, required this.attendance});

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      name: map['name'],
      attendance: map['attendance'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'attendance': attendance,
    };
  }
}