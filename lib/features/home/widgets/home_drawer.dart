
import 'dart:ffi';

import 'package:evently/core/helpers/images_icons_svgs_manager.dart';
import 'package:evently/core/helpers/spacing.dart';
import 'package:evently/core/theming/colors_manager.dart';
import 'package:evently/core/theming/styles_manager.dart';
import 'package:evently/providers/home_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key,});
  // final void Function() goToHome;

  @override
  Widget build(BuildContext context) {
    var homeProvider = Provider.of<HomeProviders>(context);
    return Drawer(
      backgroundColor: ColorsManager.primaryDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: ColorsManager.primaryLight,
            width: double.infinity,
            height: 166.h,
            alignment: Alignment.center,
            child: Text('News App',style: StylesManager.googleFont24DarkBold,),
          ),
          verticalSpace(16),
          InkWell(
            onTap: (){
              homeProvider.goToCategoriesView();
              Navigator.pop(context);
              },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Image.asset(
                    IconsManager.homeIcon,
                    width: 24,
                    height: 24,
                    fit: BoxFit.contain,
                  ),
                  horizontalSpace(12),
                  Expanded(child: Text('Go To Home',style:StylesManager.googleFont20LightBold ,)),
                ],
              ),
            ),
          ),
          verticalSpace(24),

          Divider(color: ColorsManager.primaryLight,indent: 14,endIndent: 14 ,),

          verticalSpace(24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Image.asset(
                  IconsManager.themeIcon,
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
                horizontalSpace(12),
                Text('Theme',style:StylesManager.googleFont20LightBold ,),
              ],
            ),
          ),
          verticalSpace(8),
          Row(
            children: [
              horizontalSpace(12),
              Text('Dark',style:StylesManager.googleFont20LightBold ,),
              Spacer(),
              Switch(value: true, onChanged: (_){}),
            ],
          ),
          verticalSpace(24),
          Divider(color: ColorsManager.primaryLight,indent: 14,endIndent: 14 ,),
          verticalSpace(24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Image.asset(
                  IconsManager.languageIcon,
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
                horizontalSpace(12),
                Text('Language',style:StylesManager.googleFont20LightBold ,),
              ],
            ),
          ),
          verticalSpace(8),
          Row(
            children: [
              horizontalSpace(12),
              Text('Dark',style:StylesManager.googleFont20LightBold ,),
              Spacer(),
              Switch(value: true, onChanged: (_){}),
            ],
          ),


        ],
      ),
    );
  }
}
