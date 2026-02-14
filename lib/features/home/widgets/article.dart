import 'package:evently/core/helpers/spacing.dart';
import 'package:evently/core/theming/styles_manager.dart';
import 'package:evently/models/article_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArticleItem extends StatelessWidget {
  const ArticleItem({super.key, required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14.r),
              child: Image.network(article.urlToImage),
          ),
          verticalSpace(10),
          Text(article.title, style: StylesManager.googleFont16LightBold),
          verticalSpace(10),
          Row(
            children: [
              Text(article.author, style: StylesManager.googleFont12GrayMedium),
              Spacer(),
              Text(
                article.publishedAt,
                style: StylesManager.googleFont12GrayMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
