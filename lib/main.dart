import 'package:evently/core/routing/app_routing.dart';
import 'package:evently/providers/home_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'news_app.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (context)=>HomeProviders(),child: NewsApp(appRouter: AppRouter())));
}
