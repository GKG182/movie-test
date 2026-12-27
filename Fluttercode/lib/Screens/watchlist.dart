<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/helper/app_error.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/button_nav.dart';
import 'package:movie_explorer/widgets/posters.dart';

class Watchlist extends ConsumerStatefulWidget {
  const Watchlist({super.key});

  @override
  ConsumerState<Watchlist> createState() => _WatchlistState();
}

class _WatchlistState extends ConsumerState<Watchlist> {
  @override
  Widget build(BuildContext context) {
    final bookmarks = ref.watch(boomarkProvider);
    final watchlist = ref.watch(watchListProvider);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:   Row(
          children: [
            Text("Your Watchlist", style: context.textStyles.bodyLarge,),
            SizedBox(width: 10,),
            Chip(
              backgroundColor: context.customColors.chipUnselectedBackground,
              label: Text( bookmarks.movies.toString(), style: TextStyle(color: context.customColors.chipUnselectedText),)
            ),
          ],
        )
      ),
      body: bookmarks.movies.isEmpty ?
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Your watchlist is empty", style: context.textStyles.bodyLarge,),
            FilledButton(
              style: FilledButton.styleFrom( 
                minimumSize: Size(50, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),
              onPressed: (){
                ref.read(pageIndexProiver.notifier).state = 0;
              }, 
              child: Text("Browes Movies", style: context.textStyles.bodyLarge,))
          ],
        ),
      ): watchlist.when( 
        error:(error, stackTrace) {
          return Center(
            
              child: ApiErrorView(error: error, onRetry:() => ref.invalidate(watchListProvider),),
            );
        },  
        loading: ()=> CircularProgressIndicator(),
        data: (data) {
          
          return _WatchList(movies: bookmarks.movies, emptyMsg: "Your watchlist is empty");
        },)
    );
  }
}


class _WatchList extends ConsumerWidget {
  final List<Movies> movies;
  final String emptyMsg;
  const _WatchList({required this.movies, required this.emptyMsg} );
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmark = ref.watch(boomarkProvider.notifier);
    return movies.isEmpty ?  Center(
      child: Text(emptyMsg, style:TextStyle(fontSize: 20), ),
    ) 
    
    :GridView.builder(
      itemCount: movies.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 7,
        mainAxisSpacing: 14,
        childAspectRatio: 160/250
      ), 
      itemBuilder:(context, index) {
        final url = movies[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=> DetailPage(id: url.id!)));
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
      },);
      
  }
}



=======
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/helper/app_error.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/button_nav.dart';
import 'package:movie_explorer/widgets/posters.dart';

class Watchlist extends ConsumerStatefulWidget {
  const Watchlist({super.key});

  @override
  ConsumerState<Watchlist> createState() => _WatchlistState();
}

class _WatchlistState extends ConsumerState<Watchlist> {
  @override
  Widget build(BuildContext context) {
    final bookmarks = ref.watch(boomarkProvider);
    final watchlist = ref.watch(watchListProvider);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:   Row(
          children: [
            Text("Your Watchlist", style: context.textStyles.bodyLarge,),
            SizedBox(width: 10,),
            Chip(
              backgroundColor: context.customColors.chipUnselectedBackground,
              label: Text( bookmarks.movies.toString(), style: TextStyle(color: context.customColors.chipUnselectedText),)
            ),
          ],
        )
      ),
      body: bookmarks.movies.isEmpty ?
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Your watchlist is empty", style: context.textStyles.bodyLarge,),
            FilledButton(
              style: FilledButton.styleFrom( 
                minimumSize: Size(50, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),
              onPressed: (){
                ref.read(pageIndexProiver.notifier).state = 0;
              }, 
              child: Text("Browes Movies", style: context.textStyles.bodyLarge,))
          ],
        ),
      ): watchlist.when( 
        error:(error, stackTrace) {
          return Center(
            
              child: ApiErrorView(error: error, onRetry:() => ref.invalidate(watchListProvider),),
            );
        },  
        loading: ()=> CircularProgressIndicator(),
        data: (data) {
          
          return _WatchList(movies: bookmarks.movies, emptyMsg: "Your watchlist is empty");
        },)
    );
  }
}


class _WatchList extends ConsumerWidget {
  final List<Movies> movies;
  final String emptyMsg;
  const _WatchList({required this.movies, required this.emptyMsg} );
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmark = ref.watch(boomarkProvider.notifier);
    return movies.isEmpty ?  Center(
      child: Text(emptyMsg, style:TextStyle(fontSize: 20), ),
    ) 
    
    :GridView.builder(
      itemCount: movies.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 7,
        mainAxisSpacing: 14,
        childAspectRatio: 160/250
      ), 
      itemBuilder:(context, index) {
        final url = movies[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=> DetailPage(id: url.id!)));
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
      },);
      
  }
}



>>>>>>> origin/main
