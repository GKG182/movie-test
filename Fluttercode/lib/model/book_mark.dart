<<<<<<< HEAD
import 'package:flutter_riverpod/legacy.dart';
import 'package:movie_explorer/model/fetch_data.dart';



class BookMarkState{
  final List<Movies> movies;
  BookMarkState({required this.movies});

  BookMarkState copyWith({List<Movies>? movies}) {
    return BookMarkState(
      movies: movies ?? this.movies,
    );
  }

  factory BookMarkState.initial() {
    return BookMarkState(
      movies: [],
    );
  }
}

class BookMarkNotifier extends StateNotifier<BookMarkState> {
  BookMarkNotifier() : super(BookMarkState.initial());
  void toggleBookMark(Movies movie){
    final bookmarked = state.movies.any((i)=> i.id == movie.id);

    if(bookmarked){
       state = state.copyWith(
        movies: state.movies.where((i) => i.id != movie.id).toList()
       );
    }else{
      state = state.copyWith(
        movies: [...state.movies, movie]
      );
    }
  }
  bool checkbookMark(Movies movie){
    return state.movies.any((i)=> i.id == movie.id);
  }
}

final boomarkProvider = StateNotifierProvider<BookMarkNotifier, BookMarkState>((ref)=> BookMarkNotifier()); 



=======
import 'package:flutter_riverpod/legacy.dart';
import 'package:movie_explorer/model/fetch_data.dart';



class BookMarkState{
  final List<Movies> movies;
  BookMarkState({required this.movies});

  BookMarkState copyWith({List<Movies>? movies}) {
    return BookMarkState(
      movies: movies ?? this.movies,
    );
  }

  factory BookMarkState.initial() {
    return BookMarkState(
      movies: [],
    );
  }
}

class BookMarkNotifier extends StateNotifier<BookMarkState> {
  BookMarkNotifier() : super(BookMarkState.initial());
  void toggleBookMark(Movies movie){
    final bookmarked = state.movies.any((i)=> i.id == movie.id);

    if(bookmarked){
       state = state.copyWith(
        movies: state.movies.where((i) => i.id != movie.id).toList()
       );
    }else{
      state = state.copyWith(
        movies: [...state.movies, movie]
      );
    }
  }
  bool checkbookMark(Movies movie){
    return state.movies.any((i)=> i.id == movie.id);
  }
}

final boomarkProvider = StateNotifierProvider<BookMarkNotifier, BookMarkState>((ref)=> BookMarkNotifier()); 



>>>>>>> origin/main
