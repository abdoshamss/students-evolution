class StudentModel {
  final int id;
  final String name;
  final int score;
  final String status;
  final String? image;

  StudentModel({
    required this.id,
    required this.name,
    required this.score,
    required this.status,
    this.image,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'],
      name: json['name'],
      score: json['score'],
      status: json['status'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'score': score,
      'status': status,
      'image': image,
    };
  }
}
