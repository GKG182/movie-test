<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/Screens/see_all.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/posters.dart';

class PosterLists extends ConsumerWidget {
  final MovieList movieList;
  final String title;
  final StateProvider<MovieParameter> param;
  final FutureProviderFamily<MovieList, MovieParameter> provider;
  const PosterLists({super.key,required this.movieList, required this.title, required this.param,required this.provider});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmark = ref.read(boomarkProvider.notifier);
    ref.watch(boomarkProvider);
    final urls = movieList.movies;
    
    return Column(
          children: [
          if (urls.isNotEmpty)
            Row(
              children: [
                Expanded(child: Text(title, style: context.textStyles.bodyLarge,)),
                TextButton(onPressed: (){
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (context) => SeeMore(parmProvider:param, provider: provider, movieList: movieList, emptyMsg: "No Results", title: title,)));
                }, child: Text("See All", style: context.appTextStyles.sectionSeeAll,))
              ],
            ),
            const SizedBox(height: 15,),
              SizedBox(
                height: 280,
                
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: urls.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final url = urls[index];
                                       
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(context, 
                        MaterialPageRoute(builder: (context)=> DetailPage(id: url.id!)));
                      },
                      child: PosterImage(
                        height: 250,
                        width: 180,
                        imageUrl: url.large_cover_image,
                        title: url.title,
                        year: url.year.toString(),
                        duration: convertTime(url.runtime ?? 0),
                        rating: url.rating ?? 0,
                        bookmarked:bookmark.checkbookMark(url) , 
                        onBookmarkTap:()=>bookmark.toggleBookMark(url)
                      ),
                    );
                  },
                ),
              ),
          ],
        );

  }
}

=======
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/Screens/see_all.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/posters.dart';

class PosterLists extends ConsumerWidget {
  final MovieList movieList;
  final String title;
  final StateProvider<MovieParameter> param;
  final FutureProviderFamily<MovieList, MovieParameter> provider;
  const PosterLists({super.key,required this.movieList, required this.title, required this.param,required this.provider});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmark = ref.read(boomarkProvider.notifier);
    ref.watch(boomarkProvider);
    final urls = movieList.movies;
    
    return Column(
          children: [
          if (urls.isNotEmpty)
            Row(
              children: [
                Expanded(child: Text(title, style: context.textStyles.bodyLarge,)),
                TextButton(onPressed: (){
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (context) => SeeMore(parmProvider:param, provider: provider, movieList: movieList, emptyMsg: "No Results", title: title,)));
                }, child: Text("See All", style: context.appTextStyles.sectionSeeAll,))
              ],
            ),
            const SizedBox(height: 15,),
              SizedBox(
                height: 280,
                
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: urls.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final url = urls[index];
                                       
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(context, 
                        MaterialPageRoute(builder: (context)=> DetailPage(id: url.id!)));
                      },
                      child: PosterImage(
                        height: 250,
                        width: 180,
                        imageUrl: url.large_cover_image,
                        title: url.title,
                        year: url.year.toString(),
                        duration: convertTime(url.runtime ?? 0),
                        rating: url.rating ?? 0,
                        bookmarked:bookmark.checkbookMark(url) , 
                        onBookmarkTap:()=>bookmark.toggleBookMark(url)
                      ),
                    );
                  },
                ),
              ),
          ],
        );

  }
}

>>>>>>> origin/main
