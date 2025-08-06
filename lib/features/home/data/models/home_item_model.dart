import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/home_item.dart';

part 'home_item_model.g.dart';

@JsonSerializable()
class HomeItemModel {
  final int id;
  final String title;
  @JsonKey(name: 'body')
  final String body;
  final String? imageUrl;
  final DateTime? createdAt;

  const HomeItemModel({required this.id, required this.title, required this.body, this.imageUrl, this.createdAt});

  factory HomeItemModel.fromJson(Map<String, dynamic> json) => _$HomeItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$HomeItemModelToJson(this);

  factory HomeItemModel.fromEntity(HomeItem entity) {
    return HomeItemModel(id: entity.id, title: entity.title, body: entity.description, imageUrl: entity.imageUrl, createdAt: entity.createdAt);
  }

  HomeItem toEntity() {
    return HomeItem(id: id, title: title, description: body, imageUrl: imageUrl, createdAt: createdAt);
  }
}
