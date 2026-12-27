<<<<<<< HEAD

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/helper/app_error.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/button_nav.dart';
import 'package:movie_explorer/widgets/poster_lists.dart';
import 'package:movie_explorer/widgets/posters.dart';



class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text("CineScope", style: context.theme.textTheme.bodyLarge,),
        actions: [
          IconButton(onPressed: () => ref.read(pageIndexProiver.notifier).state = 1, icon: Icon(Icons.search))    
        ],
      ),
      body:_HomeScreen(),
    );
  }
}





class _HomeScreen extends ConsumerWidget {
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final popularParam = ref.read(mostDownloadParamProvider);
    final latestParam = ref.read(latestParamProvider);
    final topParam = ref.read(topRatedParamProvider);
    final genrenParam = ref.read(generParamProvider);


    final popularmovie = ref.watch(mostDownloadProvider(popularParam));
    final latestmovie = ref.watch(latestMovieProvider(latestParam));
    final topratedmovie = ref.watch(topRatedProvider(topParam));
    final generdmovie = ref.watch(fetchListMovies(genrenParam));

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 1000,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              
            //.....................................................Popular Movie.....................................................
              SizedBox(
                height: 343,  // Fixed height for the section
                child: popularmovie.when(
          
                  error:(error, stackTrace) {
                    return Center(
                      child: ApiErrorView(error: error, onRetry:() => ref.invalidate(mostDownloadProvider(popularParam)),),
                    );
                  }, 
                  loading: () => Center(child:Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Most Downloaded"),
                      ),
                      SizedBox(height: 12,),
                      CircularProgressIndicator(),
                    ],
                  ),),
                  data: (data) {
                    
                    return PosterLists(movieList: data, title: "Most Downloaded", param: mostDownloadParamProvider, provider: mostDownloadProvider,);
                  },
                )
                
                ,
              ),
              SizedBox(height: 15,),
            //..................................................Top Rated .......................................
              SizedBox(
                height: 343,
                child:topratedmovie.when(
          
                  error:(error, stackTrace) {
                    return Center(
                    child: ApiErrorView(error: error, onRetry:() => ref.invalidate(topRatedProvider(topParam)),),
                  );
                  }, 
                  loading: () => Center(child:  Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Top Rated Movies"),
                      ),
                      CircularProgressIndicator(),
                    ],
                  ),),
                  data: (data) {
                    
                    return PosterLists(movieList: data, title: "Top Rated Movies", param: topRatedParamProvider, provider: topRatedProvider,);
                  },
                ),
              ),
              SizedBox(height: 15,),
            //........................................Latest Movie...............................................
              SizedBox(
                height: 343,
                child:latestmovie.when(
          
                  error:(error, stackTrace) {
                    return Center(
                      child: ApiErrorView(error: error, onRetry:() => ref.invalidate(latestMovieProvider(latestParam)),),
                    );
                  }, 
                  loading: () => Center(child:  Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Latest Movies"),
                      ),
                      CircularProgressIndicator(),
                    ],
                  ),),
                  data: (data) {
            
                    return PosterLists(movieList: data, title: "Latest Movies", param: latestParamProvider, provider: latestMovieProvider,);
                  },
                ),
              ),
              SizedBox(height: 15,),
                      //.......................................................List of Movies With Genre..................................
              
              SizedBox(height: 15,),
              generdmovie.when(
                error:(error, stackTrace) {
                  return ApiErrorView(error: error);
                }, 
                loading: () => CircularProgressIndicator(),
                data: (data) {
                  for (var e in data.movies) {
                    ref.read(genresProvider.notifier).state.addAll(
                      e.genres?.whereType<String>() ?? [],
                    );
                  }
                  
                  return _GenreChip(movieList: data.movies, movieCount: data.movie_count?? 0 , limit: data.limit ?? 20,);
                },
                
                )
            
            
            ],
          )
          
        ),
      ),
    )
  
      ],
    );
    
  }
}




class _GenreChip extends ConsumerStatefulWidget {

  final List<Movies> movieList;
  final int movieCount;
  final int limit;

  const _GenreChip({ required this.movieList, required this.movieCount, required this.limit});

  @override
  ConsumerState<_GenreChip> createState() => _GenreChipState();
}

final _activeGenre = StateProvider<String>((ref)=>'All');

class _GenreChipState extends ConsumerState<_GenreChip> {
  final ScrollController scrollController = ScrollController();
   @override
  
  void initState() {
    result = widget.movieList;
    final movieCount = widget.movieCount;
    final limit = widget.limit;
    totalPages = (movieCount / limit).ceil();

    super.initState();
  }

  bool isloading = false;
  bool hasError = false;
  String? errorMsg;
  List<Movies> result = [];
  int currentPage = 1;
  int totalPages = 1;

  Future<void> loadNext(String currentGenre,int pressedPage) async{
    if(isloading ||  pressedPage == currentPage) return;

    setState(() {
      isloading = true;
      hasError = false;
      errorMsg = null;
      currentPage = pressedPage;
    });

    await _getGenres(currentGenre, false);

  }


  
  
  
 Future<void> _getGenres(String genre, bool genrechanged) async {
  setState(() {
    isloading = true;
    hasError = false;
    errorMsg = null;

    if (genrechanged) {
      currentPage = 1;
    }

  });


  ref.read(_activeGenre.notifier).state = genre;

  try {
    final genreparam = MovieParameter(
      page: currentPage,
      orderBy: genre,
    );

    final data = await ref.read(
      fetchListMovies(genreparam).future,
    );

    final movieCount = data.movie_count ?? 0;
    final limit = data.limit ?? 20;

    setState(() {
      totalPages = (movieCount / limit).ceil();
      result = data.movies;
      isloading = false;
      hasError = false;
      errorMsg = null;
    });

  } catch (e) {
    setState(() {
      isloading = false;
      hasError = true;
      errorMsg = e.toString();
    });
  }
}

  
  List<int> _getVisiblePages({required int currentPage, required int totalPages,}) {
    const int maxVisiblePages = 5;

    if (totalPages <= maxVisiblePages) {
      return List.generate(
        totalPages,
        (index) => index + 1,
      );
    }

    int start = currentPage - 4;
    int end = currentPage + 5;

    if (start < 1) {
      start = 1;
      end = maxVisiblePages;
    }

    if (end > totalPages) {
      end = totalPages;
      start = totalPages - maxVisiblePages + 1;
    }

    return List.generate(
      end - start + 1,
      (index) => start + index,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = _getVisiblePages(currentPage: currentPage, totalPages: totalPages);
    final genreP = ref.watch(genresProvider).toList();
    final currentGenre = ref.watch(_activeGenre);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Genres", style: context.textStyles.bodyLarge,),
        SizedBox(height: 12,),
    //........................................................Geners Chip.......................................    
       SizedBox(
           height: 45,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: genreP.length,
              separatorBuilder: (context, index) {
                return const SizedBox(width: 8);
              },
            itemBuilder: (context, index) {
              final gone = genreP[index];
              bool isSelected = gone == currentGenre;
          
              return ChoiceChip(
                label:Text(gone, style: TextStyle(color: isSelected ? context.customColors.chipSelectedText: context.customColors.chipUnselectedText),), 
                selected: isSelected,
                backgroundColor: isSelected ? context.customColors.chipSelectedBackground:context.customColors.chipUnselectedBackground,
                onSelected: (_){
                  setState(() {
                     _getGenres(gone, true);
                  });
                },
                );
            }),
        ),
        
    //...................................................The Result.................................................   
        SizedBox(height: 25,),
        isloading ?Center(child: CircularProgressIndicator()): 
        _GenrResult(movies: result),
    //.........................................................Navigation page Number.................................
        SizedBox(height: 25,),

            SizedBox(
              height: 45,
              child: Row(
                children: [
                  IconButton(
              onPressed: (){
                setState(() {
                 if (currentPage > 1) {
                  
                    loadNext(currentGenre, currentPage - 1);
                  }
                });
              }, icon: Icon(Icons.arrow_back_ios_new)),

                  Expanded(
                    child: ListView.separated(
                      scrollDirection:  Axis.horizontal,
                      separatorBuilder:(context, index) => const SizedBox(width: 5,), 
                      itemCount: pages.length,
                      itemBuilder:(context, index) {
                        final page = pages[index];
                        return TextButton(onPressed: (){
                            loadNext(currentGenre, page);
                    
                        }, 
                        style: TextButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor: currentPage == page
                            ? context.customColors.bookmarkInactive
                            : Colors.transparent,),
                                
                        child: Text(page.toString())
                        
                        );
                      }, 
                      
                      ),
                  ),

                   
            IconButton(onPressed: (){
              setState(() {
                if (currentPage < totalPages) {
                  loadNext(currentGenre, currentPage + 1);
                }
              });
            }, 
            icon: Icon(Icons.arrow_forward_ios_rounded)),
                ],
              ),
            ),
           
          
          
        SizedBox(height: 25,),

      
      ],
    );    
  }
}

class _GenrResult extends ConsumerWidget {
  final List<Movies> movies;
  const _GenrResult({required this.movies});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
      final bookmark = ref.read(boomarkProvider.notifier);
      ref.watch(boomarkProvider);
    return LayoutBuilder(
      builder:(context,constraints){
        return  GridView.builder(
        shrinkWrap: true,
        physics:NeverScrollableScrollPhysics(),
        itemCount:movies.length,
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 240,
          crossAxisSpacing: 15,
          mainAxisSpacing: 14,
          childAspectRatio: 160/250
        ),
        itemBuilder:(context,index){
          final url = movies[index];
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
              onBookmarkTap: () => bookmark.toggleBookMark(url)
                    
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
import 'package:movie_explorer/Screens/detail_page.dart';
import 'package:movie_explorer/helper/app_error.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/button_nav.dart';
import 'package:movie_explorer/widgets/poster_lists.dart';
import 'package:movie_explorer/widgets/posters.dart';



class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text("CineScope", style: context.theme.textTheme.bodyLarge,),
        actions: [
          IconButton(onPressed: () => ref.read(pageIndexProiver.notifier).state = 1, icon: Icon(Icons.search))    
        ],
      ),
      body:_HomeScreen(),
    );
  }
}





class _HomeScreen extends ConsumerWidget {
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final popularParam = ref.read(mostDownloadParamProvider);
    final latestParam = ref.read(latestParamProvider);
    final topParam = ref.read(topRatedParamProvider);
    final genrenParam = ref.read(generParamProvider);


    final popularmovie = ref.watch(mostDownloadProvider(popularParam));
    final latestmovie = ref.watch(latestMovieProvider(latestParam));
    final topratedmovie = ref.watch(topRatedProvider(topParam));
    final generdmovie = ref.watch(fetchListMovies(genrenParam));

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 1000,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              
            //.....................................................Popular Movie.....................................................
              SizedBox(
                height: 343,  // Fixed height for the section
                child: popularmovie.when(
          
                  error:(error, stackTrace) {
                    return Center(
                      child: ApiErrorView(error: error, onRetry:() => ref.invalidate(mostDownloadProvider(popularParam)),),
                    );
                  }, 
                  loading: () => Center(child:Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Most Downloaded"),
                      ),
                      SizedBox(height: 12,),
                      CircularProgressIndicator(),
                    ],
                  ),),
                  data: (data) {
                    
                    return PosterLists(movieList: data, title: "Most Downloaded", param: mostDownloadParamProvider, provider: mostDownloadProvider,);
                  },
                )
                
                ,
              ),
              SizedBox(height: 15,),
            //..................................................Top Rated .......................................
              SizedBox(
                height: 343,
                child:topratedmovie.when(
          
                  error:(error, stackTrace) {
                    return Center(
                    child: ApiErrorView(error: error, onRetry:() => ref.invalidate(topRatedProvider(topParam)),),
                  );
                  }, 
                  loading: () => Center(child:  Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Top Rated Movies"),
                      ),
                      CircularProgressIndicator(),
                    ],
                  ),),
                  data: (data) {
                    
                    return PosterLists(movieList: data, title: "Top Rated Movies", param: topRatedParamProvider, provider: topRatedProvider,);
                  },
                ),
              ),
              SizedBox(height: 15,),
            //........................................Latest Movie...............................................
              SizedBox(
                height: 343,
                child:latestmovie.when(
          
                  error:(error, stackTrace) {
                    return Center(
                      child: ApiErrorView(error: error, onRetry:() => ref.invalidate(latestMovieProvider(latestParam)),),
                    );
                  }, 
                  loading: () => Center(child:  Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Latest Movies"),
                      ),
                      CircularProgressIndicator(),
                    ],
                  ),),
                  data: (data) {
            
                    return PosterLists(movieList: data, title: "Latest Movies", param: latestParamProvider, provider: latestMovieProvider,);
                  },
                ),
              ),
              SizedBox(height: 15,),
                      //.......................................................List of Movies With Genre..................................
              
              SizedBox(height: 15,),
              generdmovie.when(
                error:(error, stackTrace) {
                  return ApiErrorView(error: error);
                }, 
                loading: () => CircularProgressIndicator(),
                data: (data) {
                  for (var e in data.movies) {
                    ref.read(genresProvider.notifier).state.addAll(
                      e.genres?.whereType<String>() ?? [],
                    );
                  }
                  
                  return _GenreChip(movieList: data.movies, movieCount: data.movie_count?? 0 , limit: data.limit ?? 20,);
                },
                
                )
            
            
            ],
          )
          
        ),
      ),
    )
  
      ],
    );
    
  }
}




class _GenreChip extends ConsumerStatefulWidget {

  final List<Movies> movieList;
  final int movieCount;
  final int limit;

  const _GenreChip({ required this.movieList, required this.movieCount, required this.limit});

  @override
  ConsumerState<_GenreChip> createState() => _GenreChipState();
}

final _activeGenre = StateProvider<String>((ref)=>'All');

class _GenreChipState extends ConsumerState<_GenreChip> {
  final ScrollController scrollController = ScrollController();
   @override
  
  void initState() {
    result = widget.movieList;
    final movieCount = widget.movieCount;
    final limit = widget.limit;
    totalPages = (movieCount / limit).ceil();

    super.initState();
  }

  bool isloading = false;
  bool hasError = false;
  String? errorMsg;
  List<Movies> result = [];
  int currentPage = 1;
  int totalPages = 1;

  Future<void> loadNext(String currentGenre,int pressedPage) async{
    if(isloading ||  pressedPage == currentPage) return;

    setState(() {
      isloading = true;
      hasError = false;
      errorMsg = null;
      currentPage = pressedPage;
    });

    await _getGenres(currentGenre, false);

  }


  
  
  
 Future<void> _getGenres(String genre, bool genrechanged) async {
  setState(() {
    isloading = true;
    hasError = false;
    errorMsg = null;

    if (genrechanged) {
      currentPage = 1;
    }

  });


  ref.read(_activeGenre.notifier).state = genre;

  try {
    final genreparam = MovieParameter(
      page: currentPage,
      orderBy: genre,
    );

    final data = await ref.read(
      fetchListMovies(genreparam).future,
    );

    final movieCount = data.movie_count ?? 0;
    final limit = data.limit ?? 20;

    setState(() {
      totalPages = (movieCount / limit).ceil();
      result = data.movies;
      isloading = false;
      hasError = false;
      errorMsg = null;
    });

  } catch (e) {
    setState(() {
      isloading = false;
      hasError = true;
      errorMsg = e.toString();
    });
  }
}

  
  List<int> _getVisiblePages({required int currentPage, required int totalPages,}) {
    const int maxVisiblePages = 5;

    if (totalPages <= maxVisiblePages) {
      return List.generate(
        totalPages,
        (index) => index + 1,
      );
    }

    int start = currentPage - 4;
    int end = currentPage + 5;

    if (start < 1) {
      start = 1;
      end = maxVisiblePages;
    }

    if (end > totalPages) {
      end = totalPages;
      start = totalPages - maxVisiblePages + 1;
    }

    return List.generate(
      end - start + 1,
      (index) => start + index,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = _getVisiblePages(currentPage: currentPage, totalPages: totalPages);
    final genreP = ref.watch(genresProvider).toList();
    final currentGenre = ref.watch(_activeGenre);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Genres", style: context.textStyles.bodyLarge,),
        SizedBox(height: 12,),
    //........................................................Geners Chip.......................................    
       SizedBox(
           height: 45,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: genreP.length,
              separatorBuilder: (context, index) {
                return const SizedBox(width: 8);
              },
            itemBuilder: (context, index) {
              final gone = genreP[index];
              bool isSelected = gone == currentGenre;
          
              return ChoiceChip(
                label:Text(gone, style: TextStyle(color: isSelected ? context.customColors.chipSelectedText: context.customColors.chipUnselectedText),), 
                selected: isSelected,
                backgroundColor: isSelected ? context.customColors.chipSelectedBackground:context.customColors.chipUnselectedBackground,
                onSelected: (_){
                  setState(() {
                     _getGenres(gone, true);
                  });
                },
                );
            }),
        ),
        
    //...................................................The Result.................................................   
        SizedBox(height: 25,),
        isloading ?Center(child: CircularProgressIndicator()): 
        _GenrResult(movies: result),
    //.........................................................Navigation page Number.................................
        SizedBox(height: 25,),

            SizedBox(
              height: 45,
              child: Row(
                children: [
                  IconButton(
              onPressed: (){
                setState(() {
                 if (currentPage > 1) {
                  
                    loadNext(currentGenre, currentPage - 1);
                  }
                });
              }, icon: Icon(Icons.arrow_back_ios_new)),

                  Expanded(
                    child: ListView.separated(
                      scrollDirection:  Axis.horizontal,
                      separatorBuilder:(context, index) => const SizedBox(width: 5,), 
                      itemCount: pages.length,
                      itemBuilder:(context, index) {
                        final page = pages[index];
                        return TextButton(onPressed: (){
                            loadNext(currentGenre, page);
                    
                        }, 
                        style: TextButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor: currentPage == page
                            ? context.customColors.bookmarkInactive
                            : Colors.transparent,),
                                
                        child: Text(page.toString())
                        
                        );
                      }, 
                      
                      ),
                  ),

                   
            IconButton(onPressed: (){
              setState(() {
                if (currentPage < totalPages) {
                  loadNext(currentGenre, currentPage + 1);
                }
              });
            }, 
            icon: Icon(Icons.arrow_forward_ios_rounded)),
                ],
              ),
            ),
           
          
          
        SizedBox(height: 25,),

      
      ],
    );    
  }
}

class _GenrResult extends ConsumerWidget {
  final List<Movies> movies;
  const _GenrResult({required this.movies});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
      final bookmark = ref.read(boomarkProvider.notifier);
      ref.watch(boomarkProvider);
    return LayoutBuilder(
      builder:(context,constraints){
        return  GridView.builder(
        shrinkWrap: true,
        physics:NeverScrollableScrollPhysics(),
        itemCount:movies.length,
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 240,
          crossAxisSpacing: 15,
          mainAxisSpacing: 14,
          childAspectRatio: 160/250
        ),
        itemBuilder:(context,index){
          final url = movies[index];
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
              onBookmarkTap: () => bookmark.toggleBookMark(url)
                    
              ),
          );
        
        },
        
        );
    
      } 
      
     
    
    );
  }
}


>>>>>>> origin/main
