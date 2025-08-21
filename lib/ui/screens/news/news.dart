import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:news/data/api_manager.dart';
import 'package:news/data/model/source.dart';
import 'package:news/data/repositories/data_sources/new_local_datasource.dart';
import 'package:news/data/repositories/data_sources/news_remote_datasource.dart';
import 'package:news/data/repositories/news_repository.dart';
import 'package:news/ui/model/category.dm.dart';
import 'package:news/ui/screens/news/new_list.dart';
import 'package:news/ui/screens/news/news_view_model.dart';
import 'package:news/ui/utilts/extensions/build_context_extenstions.dart';
import 'package:news/ui/widgets/app_scaffold.dart';
import 'package:news/ui/widgets/error_view.dart';
import 'package:news/ui/widgets/loading_view.dart';
import 'package:provider/provider.dart';

class News extends StatefulWidget {
  final CategoryDM categoryDM;

  const News({super.key, required this.categoryDM});

  @override
  State<News> createState() => _NewsState();
}

class _NewsState extends State<News> {
  late NewsViewModel viewModel = NewsViewModel(
    NewsRepository(
      NewsRemoteDataSource(ApiManager.instance),
      NewsLocalDataSource(),
      Connectivity(),
    ),
  );

  @override
  void initState() {
    super.initState();
    viewModel.loadSources(widget.categoryDM.id, context);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => viewModel,
      child: AppScaffold(
        body: (searchQuery) {
          return Consumer<NewsViewModel>(builder: (context, _, __) {
            if (viewModel.errorMassage.isNotEmpty) {
              return ErrorView(massage: viewModel.errorMassage);
            } else if (viewModel.sources.isNotEmpty) {
              return buildTabsList(context, viewModel.sources, searchQuery);
            } else {
              return const Center(child: LoadingView());
            }
          });
        },
        appBarTitle: widget.categoryDM.text,
      ),
    );
  }

  buildTabsList(
      BuildContext context, List<Source> sources, String searchQuery) {
    return DefaultTabController(
      length: sources.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            indicatorColor: context.secondaryColor,
            dividerColor: Colors.transparent,
            labelStyle: context.textTheme.bodyMedium,
            unselectedLabelStyle: context.textTheme.bodySmall,
            tabAlignment: TabAlignment.start,
            tabs: sources.map((source) => mapSourceToTab(source)).toList(),
          ),
          Expanded(
            child: TabBarView(
              children: sources
                  .map((source) =>
                  NewList(source: source, searchQuery: searchQuery))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget mapSourceToTab(Source source) {
    return Tab(
      text: source.name,
    );
  }
}
