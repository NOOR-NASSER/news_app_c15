import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/data/api_manager.dart';
import 'package:news/data/model/article.dart';
import 'package:news/data/model/source.dart';
import 'package:news/ui/utilts/extensions/build_context_extenstions.dart';
import 'package:news/ui/widgets/error_view.dart';
import 'package:news/ui/widgets/loading_view.dart';
import 'package:url_launcher/url_launcher.dart';

class NewList extends StatefulWidget {
  final Source source ;
  final String searchQuery;


   const NewList({super.key, required this.source, required this.searchQuery});

  @override
  State<NewList> createState() => _NewListState();
}

class _NewListState extends State<NewList> {

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: ApiManager.instance.loadArticles(widget.source.id ?? "" , context.languageProvider.currentLocale , context.languageProvider.currentLocale == "ar" ? "مصر" : "Egypt"),  /// بعتلوا اني لو حولت لعربي يجيبلوا الحاجات العربية بس وكمان انا بعتلوا حاجة مرتين عشان للغلة وانوا يجلبي الحاجات بتاعة مصر


        builder: (context , snapshot){
          if(snapshot.hasError){
            var error = snapshot.error ;
            return ErrorView(massage: error.toString());
          }else if (snapshot.hasData){
            var articles = snapshot.data!;
            var searchArticles = articles.where((article) {
              return article.title?.toLowerCase().contains(widget.searchQuery.toLowerCase()) ?? false;

            }).toList();

            return buildArticlesList(context, searchArticles);

          }else{
            return  LoadingView();
          }
        }
    );
  }

  Widget buildArticlesList( BuildContext context , List<Article> articles) {
    return ListView.builder(
        itemCount: articles.length,
        itemBuilder: (context , index) => buildArticlesItem(context  , articles[index]  )
    );
  }

  Widget buildArticlesItem(BuildContext context, Article article) {
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          backgroundColor: context.secondaryColor,
          context: context,
          isScrollControlled: true,
          shape:  RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)
            ),
          ),
          builder: (_) {
            return Padding(
              padding:  EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    if (article.urlToImage != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(article.urlToImage!),
                      ),
                     SizedBox(height: 12),


                    Text(
                      article.title ?? "",
                      style: context.textTheme.titleMedium!.copyWith(
                          color: context.primaryColor
                      ),
                    ),
                     SizedBox(height: 8),


                    Text(
                      article.description ?? "No description available",
                      style: TextStyle(
                        color: context.primaryColor,
                      ),
                    ),
                     SizedBox(height: 16),


                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (article.url == null) return;
                          final Uri uri = Uri.parse(article.url!);


                          await launchUrl(
                            uri,
                            mode: LaunchMode.externalApplication,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.primaryColor,
                          padding:  EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          context.appLocale.view_full_article,
                          style: TextStyle(color:context.secondaryColor),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Container(
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
            border: Border.all(color: context.secondaryColor),
            borderRadius: BorderRadius.circular(16)
        ),
        child: Column(
          children: [
            CachedNetworkImage(
                imageUrl: article.urlToImage ?? "",
                placeholder: (_, _) => LoadingView(),
                errorWidget: (_,_ , _)=>Icon(Icons.error),
                height: context.height * 0.25,

            ),

            Text(article.title ?? "", style: context.textTheme.bodyMedium,),
            Row(
              children: [
                Expanded(
                  child: Text(
                    article.author ?? "",
                    style: context.textTheme.labelMedium,
                  ),
                ),
                Text(
                  article.getTimeAgo(article.publishedAt ?? ''  , context),
                  style: context.textTheme.labelMedium,

                )
              ],
            )
          ],
        ),

      ),
    );
  }
}
