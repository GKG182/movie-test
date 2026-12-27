<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/helper/app_error.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/expanded_text.dart';
import 'package:movie_explorer/widgets/posters.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class DetailPage extends ConsumerWidget {
  final int id;
  const DetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviedetail = ref.watch(movieDetailProvider(id));
    final screenWidth = MediaQuery.sizeOf(context).width;
    final heroHeight = (screenWidth * 0.65).clamp(280.0, 500.0);

    return Scaffold(
      body: Center(
        child: moviedetail.when(
          error: (error, stackTrace) {
            return Center(
              child: ApiErrorView(
                error: error,
                onRetry: () => ref.invalidate(movieDetailProvider(id)),
              ),
            );
          },
          loading: () => CircularProgressIndicator(),
          data: (data) {
            final movie = data.movie;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: heroHeight + 150,
                    child: _BackGroundImage(movie: movie),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: heroHeight - 150)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 12.0,
                      top: 20,
                      right: 12,
                      bottom: 12,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _Description(description: movie.description_full),
                        SizedBox(height: 10),
                        _Genres(genres: movie.genres ?? []),
                        SizedBox(height: 10),
                        _YtTrailer(movies: movie),
                        SizedBox(height: 12),
                        _Casts(casts: movie.cast ?? []),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _YtTrailer extends StatefulWidget {
  final Movies movies;
  const _YtTrailer({required this.movies});

  @override
  State<_YtTrailer> createState() => _YtTrailerState();
}

class _YtTrailerState extends State<_YtTrailer> {
  late YoutubePlayerController _controller;
  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.movies.yt_trailer_code,
      autoPlay: false,
      params: const YoutubePlayerParams(showControls: false),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ytTrailer = widget.movies.yt_trailer_code;

    return ytTrailer.isNotEmpty
        ? Container(
            width: double.infinity,
            //height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: YoutubePlayer(controller: _controller),
            ),
          )
        : Text("");
  }
}

class _Description extends StatelessWidget {
  final String description;
  const _Description({required this.description});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 62),
        Text("Overview", style: context.textStyles.bodyLarge),
        SizedBox(height: 5),
        ExpandedText(text: description),
      ],
    );
  }
}

class _Genres extends StatelessWidget {
  final List<String?> genres;
  const _Genres({required this.genres});
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(genres.length, (index) {
        return Chip(
          label: Text(genres[index]!, style: context.appTextStyles.chipLabel),
          backgroundColor: context.customColors.chipSelectedBackground,
        );
      }),
    );
  }
}

class _Casts extends StatelessWidget {
  final List<Cast> casts;
  const _Casts({required this.casts});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Casts", style: context.textStyles.bodyLarge),
        SizedBox(height: 15),
        ...List.generate(casts.length, (index) {
          final cast = casts[index];
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ClipOval(
                    child: SizedBox(
                      height: 50,
                      width: 50,
                      child: CachedMovieImage(
                        imageUrl: getProxiedImageUrl(cast.url_small_image),
                        placeholder: Container(
                          color: context.customColors.posterPlaceholder,
                          alignment: Alignment.center,
                          child: const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: Container(
                          color: context.customColors.posterPlaceholder,
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.movie_outlined,
                            color: context.colors.onSurface.withValues(
                              alpha: 0.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text("${cast.name} as ${cast.character_name}"),
                  ),
                ],
              ),
              if (index != casts.length - 1) ...[
                SizedBox(height: 12),
                const Divider(),
              ],
              SizedBox(height: 20),
            ],
          );
        }),
      ],
    );
  }
}

class _BackGroundImage extends ConsumerWidget {
  final Movies movie;
  const _BackGroundImage({required this.movie});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final custom = context.customColors;
    final boommarked = ref.read(boomarkProvider.notifier);
    ref.watch(boomarkProvider);
    final bookmarked = boommarked.checkbookMark(movie);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        // Responsive values
        final posterWidth = (width * 0.25).clamp(100.0, 180.0);
        final posterHeight = posterWidth * 1.5;

        final horizontalPadding = (width * 0.04).clamp(12.0, 30.0);

        final titleSize = (width * 0.055).clamp(20.0, 32.0);

        final infoSize = (width * 0.035).clamp(14.0, 20.0);

        final ratingSize = (width * 0.13).clamp(55.0, 75.0);

        return Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            //......................................... Background..........................................
            Positioned.fill(
              child: CachedMovieImage(
                imageUrl: getProxiedImageUrl(movie.large_cover_image),
                fit: BoxFit.cover,
                placeholder: Container(color: custom.posterPlaceholder),
                errorWidget: Container(
                  color: custom.posterPlaceholder,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.movie_outlined,
                    color: context.colors.onSurface.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),

            //.........................................Gradient............................................
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      context.theme.scaffoldBackgroundColor,
                    ],
                    stops: const [0.2, 1],
                  ),
                ),
              ),
            ),

            //...................................... Back button.............................................
            Positioned(
              top: 40,
              left: horizontalPadding,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.keyboard_backspace_rounded,
                  size: 25,
                  color: custom.bookmarkInactive,
                ),
              ),
            ),

            // .......................................Bookmark...........................................
            Positioned(
              top: 40,
              right: horizontalPadding,
              child: GestureDetector(
                onTap: () => boommarked.toggleBookMark(movie),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: custom.badgeBackground.withValues(alpha: 0.85),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    bookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 25,
                    color: bookmarked
                        ? custom.bookmarkActive
                        : custom.bookmarkInactive,
                  ),
                ),
              ),
            ),

            //............................................ Poster.......................................
            Positioned(
              bottom: -posterHeight * 0.4,
              left: horizontalPadding,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: posterWidth,
                    height: posterHeight,
                    child: CachedMovieImage(
                      imageUrl: getProxiedImageUrl(movie.large_cover_image),
                      fit: BoxFit.cover,
                      placeholder: Container(color: custom.posterPlaceholder),
                      errorWidget: Container(
                        color: custom.posterPlaceholder,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.movie_outlined,
                          color: context.colors.onSurface.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            //.............................. Movie information..............................................
            Positioned(
              bottom: -posterHeight * 0.28,
              left: horizontalPadding + posterWidth + 15,
              right: horizontalPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //.................................................... Title............................................
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Wrap(
                    spacing: 7,
                    runSpacing: 5,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    //.....................year.................
                    children: [
                      Text(
                        movie.year.toString(),
                        style: TextStyle(fontSize: infoSize),
                      ),

                      Icon(
                        Icons.circle,
                        color: custom.badgeBackground,
                        size: 7,
                      ),
                      //..................Hour.....................
                      Text(
                        convertTime(movie.runtime ?? 0),
                        style: TextStyle(fontSize: infoSize),
                      ),

                      Icon(
                        Icons.circle,
                        color: custom.badgeBackground,
                        size: 7,
                      ),
                      //...........Mp a rating.......
                      Text(
                        movie.mpa_rating,
                        style: TextStyle(fontSize: infoSize),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  _RatingCircle(rating: movie.rating ?? 0.0, size: ratingSize),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _RatingCircle extends StatelessWidget {
  final double rating;
  final double size;

  const _RatingCircle({required this.rating, this.size = 60});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            height: size * 0.83,
            width: size * 0.83,
            child: CircularProgressIndicator(
              value: rating / 10,
              strokeWidth: size * 0.067,
              backgroundColor: Colors.grey.withValues(alpha: 0.3),
              valueColor: AlwaysStoppedAnimation(ratingColors(rating)),
            ),
          ),
          Text(
            "${rating.toStringAsFixed(1)}/10",
            style: TextStyle(
              color: ratingColors(rating),
              fontSize: size * 0.2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
=======
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/helper/app_error.dart';
import 'package:movie_explorer/helper/helps.dart';
import 'package:movie_explorer/model/book_mark.dart';
import 'package:movie_explorer/model/data_provider.dart';
import 'package:movie_explorer/model/fetch_data.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/widgets/expanded_text.dart';
import 'package:movie_explorer/widgets/posters.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class DetailPage extends ConsumerWidget {
  final int id;
  const DetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviedetail = ref.watch(movieDetailProvider(id));
    final screenWidth = MediaQuery.sizeOf(context).width;
    final heroHeight = (screenWidth * 0.65).clamp(280.0, 500.0);

    return Scaffold(
      body: Center(
        child: moviedetail.when(
          error: (error, stackTrace) {
            return Center(
              child: ApiErrorView(
                error: error,
                onRetry: () => ref.invalidate(movieDetailProvider(id)),
              ),
            );
          },
          loading: () => CircularProgressIndicator(),
          data: (data) {
            final movie = data.movie;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: heroHeight + 150,
                    child: _BackGroundImage(movie: movie),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: heroHeight - 150)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 12.0,
                      top: 20,
                      right: 12,
                      bottom: 12,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _Description(description: movie.description_full),
                        SizedBox(height: 10),
                        _Genres(genres: movie.genres ?? []),
                        SizedBox(height: 10),
                        _YtTrailer(movies: movie),
                        SizedBox(height: 12),
                        _Casts(casts: movie.cast ?? []),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _YtTrailer extends StatefulWidget {
  final Movies movies;
  const _YtTrailer({required this.movies});

  @override
  State<_YtTrailer> createState() => _YtTrailerState();
}

class _YtTrailerState extends State<_YtTrailer> {
  late YoutubePlayerController _controller;
  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.movies.yt_trailer_code,
      autoPlay: false,
      params: const YoutubePlayerParams(showControls: false),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ytTrailer = widget.movies.yt_trailer_code;

    return ytTrailer.isNotEmpty
        ? Container(
            width: double.infinity,
            //height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: YoutubePlayer(controller: _controller),
            ),
          )
        : Text("");
  }
}

class _Description extends StatelessWidget {
  final String description;
  const _Description({required this.description});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 62),
        Text("Overview", style: context.textStyles.bodyLarge),
        SizedBox(height: 5),
        ExpandedText(text: description),
      ],
    );
  }
}

class _Genres extends StatelessWidget {
  final List<String?> genres;
  const _Genres({required this.genres});
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(genres.length, (index) {
        return Chip(
          label: Text(genres[index]!, style: context.appTextStyles.chipLabel),
          backgroundColor: context.customColors.chipSelectedBackground,
        );
      }),
    );
  }
}

class _Casts extends StatelessWidget {
  final List<Cast> casts;
  const _Casts({required this.casts});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Casts", style: context.textStyles.bodyLarge),
        SizedBox(height: 15),
        ...List.generate(casts.length, (index) {
          final cast = casts[index];
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ClipOval(
                    child: SizedBox(
                      height: 50,
                      width: 50,
                      child: CachedMovieImage(
                        imageUrl: getProxiedImageUrl(cast.url_small_image),
                        placeholder: Container(
                          color: context.customColors.posterPlaceholder,
                          alignment: Alignment.center,
                          child: const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: Container(
                          color: context.customColors.posterPlaceholder,
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.movie_outlined,
                            color: context.colors.onSurface.withValues(
                              alpha: 0.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text("${cast.name} as ${cast.character_name}"),
                  ),
                ],
              ),
              if (index != casts.length - 1) ...[
                SizedBox(height: 12),
                const Divider(),
              ],
              SizedBox(height: 20),
            ],
          );
        }),
      ],
    );
  }
}

class _BackGroundImage extends ConsumerWidget {
  final Movies movie;
  const _BackGroundImage({required this.movie});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final custom = context.customColors;
    final boommarked = ref.read(boomarkProvider.notifier);
    ref.watch(boomarkProvider);
    final bookmarked = boommarked.checkbookMark(movie);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        // Responsive values
        final posterWidth = (width * 0.25).clamp(100.0, 180.0);
        final posterHeight = posterWidth * 1.5;

        final horizontalPadding = (width * 0.04).clamp(12.0, 30.0);

        final titleSize = (width * 0.055).clamp(20.0, 32.0);

        final infoSize = (width * 0.035).clamp(14.0, 20.0);

        final ratingSize = (width * 0.13).clamp(55.0, 75.0);

        return Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            //......................................... Background..........................................
            Positioned.fill(
              child: CachedMovieImage(
                imageUrl: getProxiedImageUrl(movie.large_cover_image),
                fit: BoxFit.cover,
                placeholder: Container(color: custom.posterPlaceholder),
                errorWidget: Container(
                  color: custom.posterPlaceholder,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.movie_outlined,
                    color: context.colors.onSurface.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),

            //.........................................Gradient............................................
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      context.theme.scaffoldBackgroundColor,
                    ],
                    stops: const [0.2, 1],
                  ),
                ),
              ),
            ),

            //...................................... Back button.............................................
            Positioned(
              top: 40,
              left: horizontalPadding,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.keyboard_backspace_rounded,
                  size: 25,
                  color: custom.bookmarkInactive,
                ),
              ),
            ),

            // .......................................Bookmark...........................................
            Positioned(
              top: 40,
              right: horizontalPadding,
              child: GestureDetector(
                onTap: () => boommarked.toggleBookMark(movie),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: custom.badgeBackground.withValues(alpha: 0.85),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    bookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 25,
                    color: bookmarked
                        ? custom.bookmarkActive
                        : custom.bookmarkInactive,
                  ),
                ),
              ),
            ),

            //............................................ Poster.......................................
            Positioned(
              bottom: -posterHeight * 0.4,
              left: horizontalPadding,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: posterWidth,
                    height: posterHeight,
                    child: CachedMovieImage(
                      imageUrl: getProxiedImageUrl(movie.large_cover_image),
                      fit: BoxFit.cover,
                      placeholder: Container(color: custom.posterPlaceholder),
                      errorWidget: Container(
                        color: custom.posterPlaceholder,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.movie_outlined,
                          color: context.colors.onSurface.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            //.............................. Movie information..............................................
            Positioned(
              bottom: -posterHeight * 0.28,
              left: horizontalPadding + posterWidth + 15,
              right: horizontalPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //.................................................... Title............................................
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Wrap(
                    spacing: 7,
                    runSpacing: 5,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    //.....................year.................
                    children: [
                      Text(
                        movie.year.toString(),
                        style: TextStyle(fontSize: infoSize),
                      ),

                      Icon(
                        Icons.circle,
                        color: custom.badgeBackground,
                        size: 7,
                      ),
                      //..................Hour.....................
                      Text(
                        convertTime(movie.runtime ?? 0),
                        style: TextStyle(fontSize: infoSize),
                      ),

                      Icon(
                        Icons.circle,
                        color: custom.badgeBackground,
                        size: 7,
                      ),
                      //...........Mp a rating.......
                      Text(
                        movie.mpa_rating,
                        style: TextStyle(fontSize: infoSize),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  _RatingCircle(rating: movie.rating ?? 0.0, size: ratingSize),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _RatingCircle extends StatelessWidget {
  final double rating;
  final double size;

  const _RatingCircle({required this.rating, this.size = 60});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            height: size * 0.83,
            width: size * 0.83,
            child: CircularProgressIndicator(
              value: rating / 10,
              strokeWidth: size * 0.067,
              backgroundColor: Colors.grey.withValues(alpha: 0.3),
              valueColor: AlwaysStoppedAnimation(ratingColors(rating)),
            ),
          ),
          Text(
            "${rating.toStringAsFixed(1)}/10",
            style: TextStyle(
              color: ratingColors(rating),
              fontSize: size * 0.2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
>>>>>>> origin/main
