import 'package:flutter/material.dart';
import 'package:news/ui/utilts/app_assets.dart';
import 'package:news/ui/utilts/app_routes.dart';
import 'package:news/ui/utilts/extensions/build_context_extenstions.dart';

class AppScaffold extends StatefulWidget {
  final String appBarTitle;
  final Widget Function(String searchQuery) body;

  const AppScaffold({super.key, required this.appBarTitle, required this.body});

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  bool isSearching = false ;
  String searchQuery = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: Icon(Icons.menu, color: context.secondaryColor),
            );
          }
        ),
        title: isSearching
            ? TextField(
          autofocus: true,
          cursorColor: context.primaryColor,
          style: context.textTheme.bodyLarge!.copyWith(
            color: context.primaryColor,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: context.secondaryColor,
            hintText: context.appLocale.search,
            hintStyle: TextStyle(color: context.primaryColor),

            border:  OutlineInputBorder(
                borderSide: BorderSide(color: context.secondaryColor, width: 1),
                borderRadius: BorderRadius.circular(20),
            ),
          ),
          onChanged: (value) {
            setState(() {
              searchQuery = value;
            });
          },
        )
            : Text(widget.appBarTitle),
        actions: [
          SizedBox(
            width: 40,
            child: IconButton(
              onPressed: () {
                setState(() {
                  isSearching = !isSearching;
                });
              },
              icon: isSearching
                  ? ImageIcon(AssetImage(AppAssets.icClose), color: context.secondaryColor)
                  : ImageIcon(AssetImage(AppAssets.icSearch), color: context.secondaryColor),
            ),
          )
        ],
      ),
      drawer: buildDrawer(),
      body: widget.body(searchQuery),
    );
  }

  buildDrawer() =>
      Container(
        color: context.primaryColor,
        width: context.width * 0.7,
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                AppAssets.newsDrawer,
                width: double.infinity,
                  height: context.height * 0.25,
                  fit: BoxFit.cover,
                ),
                Container(
                    height: context.height * 0.25,
                    color: context.secondaryColor.withValues(alpha: 0.1),
                    child: Center(
                        child: Text(
                          "",
                          style: context.textTheme.titleMedium!.copyWith(
                              fontWeight: FontWeight.bold),))
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(18),
              child: Column(
                children: [
                  Row(
                    children: [
                      ImageIcon(AssetImage(AppAssets.icGoToHome ), color: context.secondaryColor,),
                      SizedBox(width: 8,) ,
                      InkWell(
                        onTap: (){
                          Navigator.push(context, AppRoutes.home);
                        },
                        child: Text(
                          context.appLocale.goToHome
                          , style: context.textTheme.bodyLarge!.copyWith(
                            fontWeight: FontWeight.bold , color: context.secondaryColor,),
                        ),
                      ),

                    ],
                  ) ,
                  SizedBox(height: 8,) ,
                  Divider(
                    color: context.secondaryColor,
                    thickness: 2,
                  ),
                  Row(
                    children: [
                      ImageIcon(AssetImage(AppAssets.icTheme ), color: context.secondaryColor,),
                      SizedBox(width: 8,) ,
                      Text( context.appLocale.mode
                        , style: context.textTheme.bodyLarge!.copyWith(
                          fontWeight: FontWeight.bold , color: context.secondaryColor,),
                      ),

                    ],
                  ) ,
                  SizedBox(
                    height: 12,
                  ),
                  buildThemeDropDown(),
                  SizedBox(
                    height: 12,
                  ),
                  Divider(
                    color: context.secondaryColor,
                    thickness: 2,
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Row(
                    children: [
                      ImageIcon(AssetImage(AppAssets.icLanguage ), color: context.secondaryColor,),
                      SizedBox(width: 8,) ,
                      Text( context.appLocale.language
                        , style: context.textTheme.bodyLarge!.copyWith(
                          fontWeight: FontWeight.bold , color: context.secondaryColor,),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  buildLanguageDropDown(),
                ],
              ),
            ) ,



          ],
        ),
      );

  buildThemeDropDown() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
          border: Border.all(color: context.secondaryColor),
          borderRadius: BorderRadius.circular(16)),
      child: DropdownButton<ThemeMode>(
        isExpanded: true,
        underline: SizedBox(),
        value: context.themeProvider.themeMode,
        dropdownColor: context.primaryColor,
        items: [
          DropdownMenuItem(
            value: ThemeMode.light,
            child: Text(
              "Light",
              style: context.textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: context.secondaryColor,
              ),
            ),
          ),
          DropdownMenuItem(
            value: ThemeMode.dark,
            child: Text(
              "Dark",
              style: context.textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: context.secondaryColor,
              ),
            ),
          ),
        ],
        onChanged: (newMode) {
          if (newMode == null) return;
          context.themeProvider.changeTheme(newMode);


        },
      ),
    );
  }

  buildLanguageDropDown() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
          border: Border.all(color: context.secondaryColor),
          borderRadius: BorderRadius.circular(16)),
      child: DropdownButton<String>(
        isExpanded: true,
        underline: SizedBox(),
        value: context.languageProvider.currentLocale,
        dropdownColor: context.primaryColor,
        items: [
          DropdownMenuItem(
            value: "en" ,
            child: Text(
              "English",
              style: context.textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: context.secondaryColor,
              ),
            ),
          ),
          DropdownMenuItem(
            value: "ar",
            child: Text(
              "Arabic",
              style: context.textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: context.secondaryColor,
              ),
            ),
          ),
        ],
        onChanged: (newMode) {
          if (newMode == null) return;
          context.languageProvider.changeLanguage(newMode);

        },
      ),
    );
  }
  }