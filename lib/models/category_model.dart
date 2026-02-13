import 'dart:ui';

import 'package:evently/core/helpers/images_icons_svgs_manager.dart';

class CategoryModel {
  String id;
  String imagePath;
  String title;
  CategoryModel({required this.id,required this.imagePath,required this.title,});
  static List<CategoryModel> Categories=[
    CategoryModel(id: 'id', imagePath: ImagesManager.general, title: 'General'),
    CategoryModel(id: 'id', imagePath: ImagesManager.sport, title: 'Sports'),
      CategoryModel(id: 'id', imagePath:ImagesManager.busniess, title: 'Business'),
      CategoryModel(id: 'id', imagePath: ImagesManager.entertainment, title: 'Entertainment'),
      CategoryModel(id: 'id', imagePath:ImagesManager.health, title: 'Health'),
      CategoryModel(id: 'id', imagePath:ImagesManager.science, title: 'Science'),
      CategoryModel(id: 'id', imagePath:ImagesManager.technology, title: 'Technology'),

  ];
}