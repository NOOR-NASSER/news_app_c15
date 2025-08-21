import 'package:flutter/material.dart';
import 'package:news/ui/utilts/app_routes.dart';
import 'package:news/ui/utilts/extensions/build_context_extenstions.dart';


class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {


  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2) , () {
      if(mounted){
       Navigator.push(context, AppRoutes.home );
      }
    },);
  }


  @override
  Widget build(BuildContext context ) {
    return Scaffold(
      body: Image.asset(
          context.themeProvider.providerSplashMode ,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}
