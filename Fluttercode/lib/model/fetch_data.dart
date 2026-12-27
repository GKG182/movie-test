<<<<<<< HEAD

// ignore_for_file: non_constant_identifier_names

import 'package:json_annotation/json_annotation.dart';

part 'fetch_data.g.dart';


@JsonSerializable(explicitToJson: true)
class MovieList{
  final List<Movies> movies;
  final int? limit;
  final int? movie_count;

  MovieList({required this.movies, required this.limit, required this.movie_count});
  
  factory MovieList.fromJson( Map<String,dynamic> json) => _$MovieListFromJson(json);
  Map<String,dynamic> toJson() => _$MovieListToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MovieDetail{
  final Movies movie;
  MovieDetail({required this.movie});
  
  factory MovieDetail.fromJson( Map<String,dynamic> json) => _$MovieDetailFromJson(json);
  Map<String,dynamic> toJson() => _$MovieDetailToJson(this);
}


@JsonSerializable(explicitToJson: true)
class Movies{
  @JsonKey(defaultValue: "N/a")
  final String url;
  @JsonKey(defaultValue: "N/a")
  final String title;

  final int? id;
  final int? year;
  final double? rating;
 

  final int? runtime;
  @JsonKey(defaultValue: "N/a")
  final String language;
  @JsonKey(defaultValue: "N/a")
  final String yt_trailer_code;
  @JsonKey(defaultValue: "N/a")
  final String description_full;

  @JsonKey(defaultValue: "N/a")
  final String mpa_rating ;

  @JsonKey(defaultValue: "N/a")
  final String large_cover_image;
  @JsonKey(defaultValue: "N/a")
  final String medium_cover_image;
  @JsonKey(defaultValue: "N/a")
  final String small_cover_image;
  @JsonKey(defaultValue: "N/a")
  

  final List<String?>? genres;
  final List<Cast>? cast;

  Movies({required this.url,required this.title, required this.id, required this.year, required this.rating, required this.runtime, required this.language, required this.yt_trailer_code, required this.description_full, required this.mpa_rating, required this.large_cover_image, required this.medium_cover_image, required this.small_cover_image, required this.genres,  this.cast});
  factory Movies.fromJson(Map<String,dynamic> json) => _$MoviesFromJson(json);
  Map<String,dynamic> toJson() => _$MoviesToJson(this);

}

@JsonSerializable()
class Cast{
  @JsonKey(defaultValue: "N/a")
  final String name;
  @JsonKey(defaultValue: "N/a")
  final String character_name;
  @JsonKey(defaultValue: "N/a")
  final String url_small_image;
  Cast({required this.name, required this.character_name, required this.url_small_image});

  factory Cast.fromJson(Map<String,dynamic> json) => _$CastFromJson(json);
  Map<String, dynamic> toJson() => _$CastToJson(this);
}

=======

// ignore_for_file: non_constant_identifier_names

import 'package:json_annotation/json_annotation.dart';

part 'fetch_data.g.dart';


@JsonSerializable(explicitToJson: true)
class MovieList{
  final List<Movies> movies;
  final int? limit;
  final int? movie_count;

  MovieList({required this.movies, required this.limit, required this.movie_count});
  
  factory MovieList.fromJson( Map<String,dynamic> json) => _$MovieListFromJson(json);
  Map<String,dynamic> toJson() => _$MovieListToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MovieDetail{
  final Movies movie;
  MovieDetail({required this.movie});
  
  factory MovieDetail.fromJson( Map<String,dynamic> json) => _$MovieDetailFromJson(json);
  Map<String,dynamic> toJson() => _$MovieDetailToJson(this);
}


@JsonSerializable(explicitToJson: true)
class Movies{
  @JsonKey(defaultValue: "N/a")
  final String url;
  @JsonKey(defaultValue: "N/a")
  final String title;

  final int? id;
  final int? year;
  final double? rating;
 

  final int? runtime;
  @JsonKey(defaultValue: "N/a")
  final String language;
  @JsonKey(defaultValue: "N/a")
  final String yt_trailer_code;
  @JsonKey(defaultValue: "N/a")
  final String description_full;

  @JsonKey(defaultValue: "N/a")
  final String mpa_rating ;

  @JsonKey(defaultValue: "N/a")
  final String large_cover_image;
  @JsonKey(defaultValue: "N/a")
  final String medium_cover_image;
  @JsonKey(defaultValue: "N/a")
  final String small_cover_image;
  @JsonKey(defaultValue: "N/a")
  

  final List<String?>? genres;
  final List<Cast>? cast;

  Movies({required this.url,required this.title, required this.id, required this.year, required this.rating, required this.runtime, required this.language, required this.yt_trailer_code, required this.description_full, required this.mpa_rating, required this.large_cover_image, required this.medium_cover_image, required this.small_cover_image, required this.genres,  this.cast});
  factory Movies.fromJson(Map<String,dynamic> json) => _$MoviesFromJson(json);
  Map<String,dynamic> toJson() => _$MoviesToJson(this);

}

@JsonSerializable()
class Cast{
  @JsonKey(defaultValue: "N/a")
  final String name;
  @JsonKey(defaultValue: "N/a")
  final String character_name;
  @JsonKey(defaultValue: "N/a")
  final String url_small_image;
  Cast({required this.name, required this.character_name, required this.url_small_image});

  factory Cast.fromJson(Map<String,dynamic> json) => _$CastFromJson(json);
  Map<String, dynamic> toJson() => _$CastToJson(this);
}

>>>>>>> origin/main
