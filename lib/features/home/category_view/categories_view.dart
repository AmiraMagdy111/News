

import 'package:evently/providers/home_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/helpers/spacing.dart';
import '../../../core/theming/styles_manager.dart';
import '../../../models/category_model.dart';
import '../widgets/category_item.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key,});
  // final void Function(CategoryModel) onCategoryItemClicked;

  @override
  Widget build(BuildContext context) {
    var homeProvider = Provider.of<HomeProviders>(context);
    return Column(
      children: [
        Text("Good Morning\nHere is Some News For You",
          style: StylesManager.googleFont24LightMedium,
        ),
        verticalSpace(16),
        Expanded(child: ListView.separated(
            itemBuilder:(context,index)=>InkWell(
                onTap:(){ homeProvider.goToSourcesView(CategoryModel.Categories[index]);},
                child: CategoryItem(category: CategoryModel.Categories[index])) ,
            separatorBuilder: (context,index)=> verticalSpace(16),
            itemCount: CategoryModel.Categories.length),
        ),

      ],
    );
  }
}
