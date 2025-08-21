import 'package:flutter/material.dart';
import 'package:news/data/model/source.dart';
import 'package:news/data/repositories/news_repository.dart';
import 'package:news/ui/utilts/extensions/build_context_extenstions.dart';

class NewsViewModel extends ChangeNotifier {


  NewsRepository newsRepository;
  NewsViewModel(this.newsRepository);

  List<Source> sources = [];
  var isLoading = false ;
  var errorMassage = "";

  loadSources(String categoryId , BuildContext context )async{
    try{
      isLoading = true ;
      notifyListeners();
      sources = (await newsRepository.loadSources(categoryId , context.languageProvider.currentLocale ))!; /// انا حطيت ال قوس علي await عشان احط ! علي الحاجة الي راجعة من ال future
      isLoading = false;
      notifyListeners();
    }catch(e){
      errorMassage = e.toString();
    }

  }
}

