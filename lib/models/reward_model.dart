class RewardModel {
  final int id;
  final String title;
  final int price;
  final String? image;

  RewardModel({
    required this.id,
    required this.title,
    required this.price,
    this.image,
  });

  factory RewardModel.fromJson(Map<String, dynamic> json) {
    return RewardModel(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      image: json['image'],
    );
  }
}
