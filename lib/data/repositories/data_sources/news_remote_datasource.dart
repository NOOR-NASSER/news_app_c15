import 'package:news/data/api_manager.dart';
import 'package:news/data/model/source.dart';

class NewsRemoteDataSource{
  ApiManager apiManager ;

  NewsRemoteDataSource(this.apiManager);

  Future<List<Source>?>loadSources(String categoryId , String language ){

    return apiManager.loadSources(language, categoryId);
  }
}