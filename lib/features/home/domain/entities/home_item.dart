import 'package:equatable/equatable.dart';

class HomeItem extends Equatable {
  const HomeItem({required this.id, required this.title, required this.description, this.imageUrl, this.createdAt});

  final int id;
  final String title;
  final String description;
  final String? imageUrl;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, title, description, imageUrl, createdAt];
}
