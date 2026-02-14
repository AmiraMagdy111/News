import 'package:evently/core/helpers/spacing.dart';
import 'package:evently/core/theming/colors_manager.dart';
import 'package:evently/core/theming/styles_manager.dart';
import 'package:evently/features/home/widgets/article.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/sources.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../models/article_item.dart';

class SourcesView extends StatelessWidget {
   SourcesView({super.key, required this.category});

  final CategoryModel category;
///from Api
  List<Sources> sources = [
    Sources(
        id: 'id', name: 'name', description: 'description', url: 'url', category: 'general', language: 'en', country: 'us'),
    Sources(id: 'id', name: 'name', description: 'description', url: 'url', category: 'general', language: 'en', country: 'us'),
    Sources(id: 'id', name: 'name', description: 'description', url: 'url', category: 'general', language: 'en', country: 'us'),
    Sources(id: 'id', name: 'name', description: 'description', url: 'url', category: 'general', language: 'en', country: 'us'),
    Sources(id: 'id', name: 'name', description: 'description', url: 'url', category: 'general', language: 'en', country: 'us'),
  ];
  ///from Api
   List<Article>articles=[
     Article(
         source:    Sources(
             id: 'id', name: 'name', description: 'description', url: 'url', category: 'general', language: 'en', country: 'us'),
         author: 'author', title: 'title', description: 'description', url: 'url', urlToImage: 'urlToImage', publishedAt: 'publishedAt', content: 'content')
   ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: sources.length,
          child: TabBar(
            tabAlignment: TabAlignment.start,
            indicatorColor: ColorsManager.primaryLight,
            dividerColor: Colors.transparent,
            isScrollable: true,
            labelStyle: StylesManager.googleFont16LightMedium,
            unselectedLabelStyle: StylesManager.googleFont14LightMedium,
            tabs: sources.map((sources) => Tab(text: sources.name)).toList(),
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemBuilder: (context,index)=>ArticleItem(article: articles[index]),
            separatorBuilder: (context,index)=>verticalSpace(16),
            itemCount: 30,
          ),
        ),
      ],
    );
  }
}
