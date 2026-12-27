<<<<<<< HEAD


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/widgets/posters.dart';

class SeeMore extends ConsumerStatefulWidget {
  final String title;
  final StateProvider<MovieParameter>? parmProvider;
  final FutureProviderFamily<MovieList, MovieParameter>? provider;
  final MovieList movieList;
  final List<Movies>? moviesss;
  final String emptyMsg;
  const SeeMore({super.key, required this.title, this.parmProvider,required this.movieList, required this.emptyMsg, this.provider,  this.moviesss});

  @override
  ConsumerState<SeeMore> createState() => _SeeMoreState();
}

class _SeeMoreState extends ConsumerState<SeeMore> {
  final ScrollController _scrollController = ScrollController();
  bool isloading = false;
  bool hasError = false;
  bool hasMore = true;
  String? errorMsg;
  int currentPage = 1;
  List<Movies> results = [];

  @override
  void initState() {
    results = widget.movieList.movies;
    _scrollController.addListener(onscroll);

    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollController.removeListener(onscroll);
    super.dispose();
  }

  void onscroll(){
    if(_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200){
      loadMore();
    }
  }
  Future<void> _fetchMovie() async{
    if(widget.parmProvider == null) return;
    setState(() {
      hasError = false;
      isloading = true;
      errorMsg = null;
    });
    
    try{
    final newList =  ref.read(widget.parmProvider!.notifier).state.copyWith(
      page: currentPage
    );
    final movie = await ref.read(widget.provider!(newList).future);

    final movieCount = movie.movie_count;
    final limit = movie.limit;
    final totalPage = (movieCount! / limit!).ceil();

      setState(() {
        isloading = false;
        if (currentPage == 1) {
          results = movie.movies;
        } else {
          results.addAll(movie.movies);
        }
        hasMore = totalPage > currentPage;
      });


    }catch(e){
      setState(() {
        isloading = false;
        hasError = true;
        errorMsg = e.toString();
      });
      
    }
    
  }
  
  void loadMore(){
    if(hasError || isloading || !hasMore) return;

    setState(() {
      isloading = true;
      hasError = false;
      errorMsg = null;
      currentPage ++;
    });

    _fetchMovie();

  }
  



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.keyboard_backspace_rounded,)),
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: _ListMovie(imgs: results,emptyMsg: widget.emptyMsg, scrollController: _scrollController, ) ,
    );
  }
}

class _ListMovie extends ConsumerWidget {
  final List<Movies> imgs;
  final String emptyMsg;
  final ScrollController scrollController;
  const _ListMovie({required this.imgs, required this.emptyMsg, required this.scrollController} );
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmark = ref.read(boomarkProvider.notifier);
    ref.watch(boomarkProvider);
    return imgs.isEmpty ?  Center(
      child: Text(emptyMsg, style:TextStyle(fontSize: 20), ),
    ) 
    
    :LayoutBuilder(
      builder: (context, constraints){
        return GridView.builder(
        controller: scrollController,
        itemCount: imgs.length,
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 240,
          crossAxisSpacing: 15,
          mainAxisSpacing: 14,
          childAspectRatio: 160/250
        ), 
        itemBuilder:(context, index) {
          final url = imgs[index];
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
              onBookmarkTap:()=>bookmark.toggleBookMark(url)
              
              ),
          );
        },
      );
    
      }
      
      
      );
      
  }
}


=======


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/widgets/posters.dart';

class SeeMore extends ConsumerStatefulWidget {
  final String title;
  final StateProvider<MovieParameter>? parmProvider;
  final FutureProviderFamily<MovieList, MovieParameter>? provider;
  final MovieList movieList;
  final List<Movies>? moviesss;
  final String emptyMsg;
  const SeeMore({super.key, required this.title, this.parmProvider,required this.movieList, required this.emptyMsg, this.provider,  this.moviesss});

  @override
  ConsumerState<SeeMore> createState() => _SeeMoreState();
}

class _SeeMoreState extends ConsumerState<SeeMore> {
  final ScrollController _scrollController = ScrollController();
  bool isloading = false;
  bool hasError = false;
  bool hasMore = true;
  String? errorMsg;
  int currentPage = 1;
  List<Movies> results = [];

  @override
  void initState() {
    results = widget.movieList.movies;
    _scrollController.addListener(onscroll);

    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollController.removeListener(onscroll);
    super.dispose();
  }

  void onscroll(){
    if(_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200){
      loadMore();
    }
  }
  Future<void> _fetchMovie() async{
    if(widget.parmProvider == null) return;
    setState(() {
      hasError = false;
      isloading = true;
      errorMsg = null;
    });
    
    try{
    final newList =  ref.read(widget.parmProvider!.notifier).state.copyWith(
      page: currentPage
    );
    final movie = await ref.read(widget.provider!(newList).future);

    final movieCount = movie.movie_count;
    final limit = movie.limit;
    final totalPage = (movieCount! / limit!).ceil();

      setState(() {
        isloading = false;
        if (currentPage == 1) {
          results = movie.movies;
        } else {
          results.addAll(movie.movies);
        }
        hasMore = totalPage > currentPage;
      });


    }catch(e){
      setState(() {
        isloading = false;
        hasError = true;
        errorMsg = e.toString();
      });
      
    }
    
  }
  
  void loadMore(){
    if(hasError || isloading || !hasMore) return;

    setState(() {
      isloading = true;
      hasError = false;
      errorMsg = null;
      currentPage ++;
    });

    _fetchMovie();

  }
  



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.keyboard_backspace_rounded,)),
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: _ListMovie(imgs: results,emptyMsg: widget.emptyMsg, scrollController: _scrollController, ) ,
    );
  }
}

class _ListMovie extends ConsumerWidget {
  final List<Movies> imgs;
  final String emptyMsg;
  final ScrollController scrollController;
  const _ListMovie({required this.imgs, required this.emptyMsg, required this.scrollController} );
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmark = ref.read(boomarkProvider.notifier);
    ref.watch(boomarkProvider);
    return imgs.isEmpty ?  Center(
      child: Text(emptyMsg, style:TextStyle(fontSize: 20), ),
    ) 
    
    :LayoutBuilder(
      builder: (context, constraints){
        return GridView.builder(
        controller: scrollController,
        itemCount: imgs.length,
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 240,
          crossAxisSpacing: 15,
          mainAxisSpacing: 14,
          childAspectRatio: 160/250
        ), 
        itemBuilder:(context, index) {
          final url = imgs[index];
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
              onBookmarkTap:()=>bookmark.toggleBookMark(url)
              
              ),
          );
        },
      );
    
      }
      
      
      );
      
  }
}


>>>>>>> origin/main
