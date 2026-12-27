<<<<<<< HEAD


import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/posters.dart';
import 'package:movie_explorer/widgets/text_input.dart';

class SearchPage extends ConsumerStatefulWidget {

  const SearchPage({super.key});
  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}


class _SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  

  bool isloading = false;
  bool hasError = false;
  String? errorMsg;
  List<Movies> results = [];
  int currentPage = 1;
  bool hasMore = true;

  @override
  void initState() {
    _controller.addListener(onSearch);
    _scrollController.addListener(onscroll);
    super.initState();
  }

  @override
  void dispose() {
    _controller.removeListener(onSearch);
    _scrollController.removeListener(onscroll);
    _debouncing?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }
  
  Timer? _debouncing;

  void onSearch() {
  _debouncing?.cancel();

  final searchInput = _controller.text.trim();

  if (searchInput.isEmpty) {
    setState(() {
      results = [];
      currentPage = 1;
      hasMore = true;
      hasError = false;
      errorMsg = null;
      isloading = false;
    });
    return;
  }

  setState(() {
    hasError = false;
    errorMsg = null;
    results = [];
    currentPage = 1;
    hasMore = true;
    isloading = true;
  });

  _debouncing = Timer(
    const Duration(milliseconds: 500),
    () {
      performSearch(searchInput);
    },
  );
}

  Future<void> performSearch(String searchInput) async {
    if (searchInput.trim().isEmpty) return;

    setState(() {
      isloading = true;
      hasError = false;
      errorMsg = null;
    });

    try {
      final searchparam = MovieParameter(
        page: currentPage,
        orderBy: searchInput,
      );

      final data = await ref.read(
        searchProvider(searchparam).future,
      );

      final movieCount = data.movie_count ?? 0;
      final limit = data.limit ?? 20;
      final totalPage = (movieCount / limit).ceil();

      if (!mounted) return;

      setState(() {
        isloading = false;

        if (currentPage == 1) {
          results = data.movies;
        } else {
          results.addAll(data.movies);
        }

        hasMore = totalPage > currentPage;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isloading = false;
        hasError = true;
        errorMsg = e.toString();
      });
    }
  }

  void clearSearch(){
    _debouncing?.cancel();
    _controller.clear();

    setState(() {
      hasError = false;
      isloading = false;
      errorMsg = null;
      results = [];

    });

  }

  void onscroll(){
    if(_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200){
      loadMore();
    }

  }

  void loadMore(){
    if(isloading || !hasMore || hasError) return;

    setState(() {
      isloading = true;
      hasError = false;
      errorMsg = null;
      currentPage++;
    });

    performSearch(_controller.text);

  }

  void retry() => loadMore();
  @override
  Widget build(BuildContext context){
    return Scaffold(
      
      appBar:AppBar(title: SearchInput(controller: _controller, focusNode: _focusNode, onClear: clearSearch,)) ,
      body: isloading && results.isEmpty
    ? Center(child: CircularProgressIndicator())
    : hasError && results.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error, size: 64, color: Colors.red),
                SizedBox(height: 16),
                Text(errorMsg ?? 'Failed to load data'),
                SizedBox(height: 16),
                ElevatedButton(onPressed: retry, child: Text('Retry')),
              ],
            ),
          )
        : Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
              children: [
                results.isNotEmpty
                    ? Align(
                      alignment: Alignment.topLeft,
                      child: Text('Search Result for "${_controller.text}"', style: context.textStyles.bodyLarge,))
                    : Text(''),
                SizedBox(height: 12),
                _Results(
                  results: results,
                  scrollController: _scrollController,
                  hasmore: hasMore,
                ),
                if (hasError && results.isNotEmpty)
                  Container(
                    padding: EdgeInsets.all(12),
                    color: Colors.red.shade50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.warning, color: Colors.red),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            errorMsg ?? 'Failed to load more items',
                            style: TextStyle(color: Colors.red.shade700),
                          ),
                        ),
                        TextButton(onPressed: retry, child: Text('Retry')),
                      ],
                    ),
                  ),
              ],
            ),
        ),
    );
  }
}


class _Results extends ConsumerWidget {
  final List<Movies> results;
  final bool hasmore;
  final ScrollController scrollController;
  const _Results({required this.results, required this.scrollController, required this.hasmore, });


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmark = ref.watch(boomarkProvider.notifier);
    return results.isEmpty ?  Center(
      child: Text("Search Movie...", style:TextStyle(fontSize: 20), ),
    ) 
    
    :Expanded(
          child: GridView.builder(
            controller: scrollController,
            itemCount: results.length + (hasmore ? 1: 0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 7,
              mainAxisSpacing: 14,
              childAspectRatio: 160/250
            ), 
            itemBuilder:(context, index) {
              
              if (index == results.length) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final url = results[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (context) => DetailPage(id: url.id!)));
                },
                child: PosterImage(
                  imageUrl: url.large_cover_image, 
                  title: url.title, 
                  year: url.year.toString(), 
                  duration: convertTime(url.runtime ?? 10), 
                  rating: url.rating ?? 0, 
                  bookmarked:bookmark.checkbookMark(url) , 
                  onBookmarkTap:()=>bookmark.toggleBookMark(url)),
              );
            },),
        );
      
  }
}

=======


import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/posters.dart';
import 'package:movie_explorer/widgets/text_input.dart';

class SearchPage extends ConsumerStatefulWidget {

  const SearchPage({super.key});
  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}


class _SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  

  bool isloading = false;
  bool hasError = false;
  String? errorMsg;
  List<Movies> results = [];
  int currentPage = 1;
  bool hasMore = true;

  @override
  void initState() {
    _controller.addListener(onSearch);
    _scrollController.addListener(onscroll);
    super.initState();
  }

  @override
  void dispose() {
    _controller.removeListener(onSearch);
    _scrollController.removeListener(onscroll);
    _debouncing?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }
  
  Timer? _debouncing;

  void onSearch() {
  _debouncing?.cancel();

  final searchInput = _controller.text.trim();

  if (searchInput.isEmpty) {
    setState(() {
      results = [];
      currentPage = 1;
      hasMore = true;
      hasError = false;
      errorMsg = null;
      isloading = false;
    });
    return;
  }

  setState(() {
    hasError = false;
    errorMsg = null;
    results = [];
    currentPage = 1;
    hasMore = true;
    isloading = true;
  });

  _debouncing = Timer(
    const Duration(milliseconds: 500),
    () {
      performSearch(searchInput);
    },
  );
}

  Future<void> performSearch(String searchInput) async {
    if (searchInput.trim().isEmpty) return;

    setState(() {
      isloading = true;
      hasError = false;
      errorMsg = null;
    });

    try {
      final searchparam = MovieParameter(
        page: currentPage,
        orderBy: searchInput,
      );

      final data = await ref.read(
        searchProvider(searchparam).future,
      );

      final movieCount = data.movie_count ?? 0;
      final limit = data.limit ?? 20;
      final totalPage = (movieCount / limit).ceil();

      if (!mounted) return;

      setState(() {
        isloading = false;

        if (currentPage == 1) {
          results = data.movies;
        } else {
          results.addAll(data.movies);
        }

        hasMore = totalPage > currentPage;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isloading = false;
        hasError = true;
        errorMsg = e.toString();
      });
    }
  }

  void clearSearch(){
    _debouncing?.cancel();
    _controller.clear();

    setState(() {
      hasError = false;
      isloading = false;
      errorMsg = null;
      results = [];

    });

  }

  void onscroll(){
    if(_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200){
      loadMore();
    }

  }

  void loadMore(){
    if(isloading || !hasMore || hasError) return;

    setState(() {
      isloading = true;
      hasError = false;
      errorMsg = null;
      currentPage++;
    });

    performSearch(_controller.text);

  }

  void retry() => loadMore();
  @override
  Widget build(BuildContext context){
    return Scaffold(
      
      appBar:AppBar(title: SearchInput(controller: _controller, focusNode: _focusNode, onClear: clearSearch,)) ,
      body: isloading && results.isEmpty
    ? Center(child: CircularProgressIndicator())
    : hasError && results.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error, size: 64, color: Colors.red),
                SizedBox(height: 16),
                Text(errorMsg ?? 'Failed to load data'),
                SizedBox(height: 16),
                ElevatedButton(onPressed: retry, child: Text('Retry')),
              ],
            ),
          )
        : Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
              children: [
                results.isNotEmpty
                    ? Align(
                      alignment: Alignment.topLeft,
                      child: Text('Search Result for "${_controller.text}"', style: context.textStyles.bodyLarge,))
                    : Text(''),
                SizedBox(height: 12),
                _Results(
                  results: results,
                  scrollController: _scrollController,
                  hasmore: hasMore,
                ),
                if (hasError && results.isNotEmpty)
                  Container(
                    padding: EdgeInsets.all(12),
                    color: Colors.red.shade50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.warning, color: Colors.red),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            errorMsg ?? 'Failed to load more items',
                            style: TextStyle(color: Colors.red.shade700),
                          ),
                        ),
                        TextButton(onPressed: retry, child: Text('Retry')),
                      ],
                    ),
                  ),
              ],
            ),
        ),
    );
  }
}


class _Results extends ConsumerWidget {
  final List<Movies> results;
  final bool hasmore;
  final ScrollController scrollController;
  const _Results({required this.results, required this.scrollController, required this.hasmore, });


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmark = ref.watch(boomarkProvider.notifier);
    return results.isEmpty ?  Center(
      child: Text("Search Movie...", style:TextStyle(fontSize: 20), ),
    ) 
    
    :Expanded(
          child: GridView.builder(
            controller: scrollController,
            itemCount: results.length + (hasmore ? 1: 0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 7,
              mainAxisSpacing: 14,
              childAspectRatio: 160/250
            ), 
            itemBuilder:(context, index) {
              
              if (index == results.length) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final url = results[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (context) => DetailPage(id: url.id!)));
                },
                child: PosterImage(
                  imageUrl: url.large_cover_image, 
                  title: url.title, 
                  year: url.year.toString(), 
                  duration: convertTime(url.runtime ?? 10), 
                  rating: url.rating ?? 0, 
                  bookmarked:bookmark.checkbookMark(url) , 
                  onBookmarkTap:()=>bookmark.toggleBookMark(url)),
              );
            },),
        );
      
  }
}

>>>>>>> origin/main
