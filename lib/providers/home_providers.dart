import 'package:evently/features/home/category_view/categories_view.dart';
import 'package:evently/features/home/sources_view/sources_view.dart';
import 'package:evently/models/category_model.dart';
import 'package:flutter/cupertino.dart';

class HomeProviders extends ChangeNotifier{
  Widget homeView = CategoriesView();
  String title ='Home';

  void goToSourcesView(CategoryModel category){
    homeView= SourcesView(category: category);
    title=category.title;
    notifyListeners();
  }

  void goToCategoriesView(){
    homeView= CategoriesView();
    notifyListeners();
  }


}