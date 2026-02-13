
import 'package:evently/core/helpers/spacing.dart';
import 'package:evently/core/theming/styles_manager.dart';
import 'package:evently/features/home/category_view/categories_view.dart';
import 'package:evently/features/home/sources_view/sources_view.dart';
import 'package:evently/features/home/widgets/category_item.dart';
import 'package:evently/features/home/widgets/home_drawer.dart';
import 'package:evently/models/category_model.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
 late Widget homeView =CategoriesView(onCategoryItemClicked: OnCategoryItemClicked);
 String title='Home';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text(title),
      ),
      drawer: HomeDrawer(goToHome:GoToHome,),
      body: homeView,
    );
  }

  void OnCategoryItemClicked(CategoryModel selectedCategory){
    homeView=SourcesView();
    title=selectedCategory.title;
    setState(() {

    });
  }
void GoToHome(){
    homeView = CategoriesView(onCategoryItemClicked: OnCategoryItemClicked);
    Navigator.pop(context);
    setState(() {

    });
}

}
