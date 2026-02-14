
import 'package:evently/core/helpers/spacing.dart';
import 'package:evently/core/theming/styles_manager.dart';
import 'package:evently/features/home/category_view/categories_view.dart';
import 'package:evently/features/home/sources_view/sources_view.dart';
import 'package:evently/features/home/widgets/category_item.dart';
import 'package:evently/features/home/widgets/home_drawer.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/providers/home_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    var homeProvider = Provider.of<HomeProviders>(context);
    return Scaffold(
      appBar:AppBar(
        title: Text(homeProvider.title),
      ),
      drawer: HomeDrawer(),
      body: homeProvider.homeView,
    );
  }
//
//   void OnCategoryItemClicked(CategoryModel selectedCategory){
//     homeView=SourcesView();
//     title=selectedCategory.title;
//     setState(() {
//
//     });
//   }
// void GoToHome(){
//     homeView = CategoriesView();
//     Navigator.pop(context);
//     setState(() {
//
//     });
// }

}
