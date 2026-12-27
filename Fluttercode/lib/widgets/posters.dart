<<<<<<< HEAD
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:movie_explorer/theme/app_theme.dart';

String getProxiedImageUrl(String imageUrl) {
  return Uri.https('serveproxy.com', '/', {'url': imageUrl}).toString();
}

class CachedMovieImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit? fit;
  final Widget placeholder;
  final Widget errorWidget;
  final Map<String, String>? httpHeaders;

  const CachedMovieImage({
    super.key,
    required this.imageUrl,
    required this.placeholder,
    required this.errorWidget,
    this.fit,
    this.httpHeaders,
  });

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return Image.network(
        imageUrl,
        fit: fit,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : placeholder,
        errorBuilder: (context, error, stackTrace) => errorWidget,
      );
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: fit,
      httpHeaders: httpHeaders,
      placeholder: (context, url) => placeholder,
      errorWidget: (context, url, error) => errorWidget,
    );
  }
}

class PosterImage extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String year;
  final String duration;
  final double rating;
  final bool bookmarked;
  final VoidCallback onBookmarkTap;
  final double? width;
  final double? height;

  const PosterImage({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.year,
    required this.duration,
    required this.rating,
    required this.bookmarked,
    required this.onBookmarkTap,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final custom = context.customColors;
    //final ratingColor = context.appTextStyles.ratingBadge;

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            //..................................................Poster Image.....................................................
            // The image itself
            CachedMovieImage(
              imageUrl: getProxiedImageUrl(imageUrl),
              fit: BoxFit.fill,
              httpHeaders: {
                'User-Agent': 'Mozilla/5.0',
                'Referer': 'https://yts.pw/',
              },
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

            //..................................................INfos.............................................
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      custom.posterOverlayStart,
                      custom.posterOverlayEnd,
                    ],
                    stops: const [0.4, 1.0],
                  ),
                ),
              ),
            ),
            //.................................................BookMark Button........................................................
            // Bookmark toggle, top-right
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: onBookmarkTap,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: custom.badgeBackground.withValues(alpha: 0.85),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    bookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 16,
                    color: bookmarked
                        ? custom.bookmarkActive
                        : custom.bookmarkInactive,
                  ),
                ),
              ),
            ),

            // Rating badge, title, and meta caption
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //.............................................Title.......................................
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleSmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),

                  //.............................................Year , Duration .......................................
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '$year · $duration',
                          style: context.appTextStyles.metaCaption.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ),
                      //.............................................Rating.......................................
                      Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: custom.ratingStar,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        rating.toStringAsFixed(1),
                        style: TextStyle(
                          color: ratingColors(
                            double.parse(rating.toStringAsFixed(1)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Color ratingColors(double? rating) {
  if (rating != null) {
    if (rating < 5.0 || rating == 5) {
      return Colors.red;
    } else if (rating < 7 || rating == 7) {
      return Colors.amber;
    } else {
      return Colors.green;
    }
  }
  return Colors.grey;
}
=======
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:movie_explorer/theme/app_theme.dart';

String getProxiedImageUrl(String imageUrl) {
  return Uri.https('serveproxy.com', '/', {'url': imageUrl}).toString();
}

class CachedMovieImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit? fit;
  final Widget placeholder;
  final Widget errorWidget;
  final Map<String, String>? httpHeaders;

  const CachedMovieImage({
    super.key,
    required this.imageUrl,
    required this.placeholder,
    required this.errorWidget,
    this.fit,
    this.httpHeaders,
  });

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return Image.network(
        imageUrl,
        fit: fit,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : placeholder,
        errorBuilder: (context, error, stackTrace) => errorWidget,
      );
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: fit,
      httpHeaders: httpHeaders,
      placeholder: (context, url) => placeholder,
      errorWidget: (context, url, error) => errorWidget,
    );
  }
}

class PosterImage extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String year;
  final String duration;
  final double rating;
  final bool bookmarked;
  final VoidCallback onBookmarkTap;
  final double? width;
  final double? height;

  const PosterImage({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.year,
    required this.duration,
    required this.rating,
    required this.bookmarked,
    required this.onBookmarkTap,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final custom = context.customColors;
    //final ratingColor = context.appTextStyles.ratingBadge;

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            //..................................................Poster Image.....................................................
            // The image itself
            CachedMovieImage(
              imageUrl: getProxiedImageUrl(imageUrl),
              fit: BoxFit.fill,
              httpHeaders: {
                'User-Agent': 'Mozilla/5.0',
                'Referer': 'https://yts.pw/',
              },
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

            //..................................................INfos.............................................
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      custom.posterOverlayStart,
                      custom.posterOverlayEnd,
                    ],
                    stops: const [0.4, 1.0],
                  ),
                ),
              ),
            ),
            //.................................................BookMark Button........................................................
            // Bookmark toggle, top-right
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: onBookmarkTap,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: custom.badgeBackground.withValues(alpha: 0.85),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    bookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 16,
                    color: bookmarked
                        ? custom.bookmarkActive
                        : custom.bookmarkInactive,
                  ),
                ),
              ),
            ),

            // Rating badge, title, and meta caption
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //.............................................Title.......................................
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleSmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),

                  //.............................................Year , Duration .......................................
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '$year · $duration',
                          style: context.appTextStyles.metaCaption.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ),
                      //.............................................Rating.......................................
                      Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: custom.ratingStar,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        rating.toStringAsFixed(1),
                        style: TextStyle(
                          color: ratingColors(
                            double.parse(rating.toStringAsFixed(1)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Color ratingColors(double? rating) {
  if (rating != null) {
    if (rating < 5.0 || rating == 5) {
      return Colors.red;
    } else if (rating < 7 || rating == 7) {
      return Colors.amber;
    } else {
      return Colors.green;
    }
  }
  return Colors.grey;
}
>>>>>>> origin/main
