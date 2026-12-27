<<<<<<< HEAD


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/Screens/home_page.dart';
import 'package:movie_explorer/Screens/porfile_page.dart';
import 'package:movie_explorer/Screens/search.dart';
import 'package:movie_explorer/Screens/watchlist.dart';
import 'package:movie_explorer/widgets/button_nav.dart';
import 'package:movie_explorer/widgets/connectivity_wrapper.dart';
import '../theme/theme_providers.dart';


final navigatorKey = GlobalKey<NavigatorState>();
/*
void main() {
  runApp(ProviderScope(child: MovieExplorerApp()));
}
*/
void main() async{

  runApp(ProviderScope(child: MovieExplorerApp()));
  
}





class MovieExplorerApp extends ConsumerWidget {
  const MovieExplorerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // These two rebuild only when the selected palette changes.
    final lightTheme = ref.watch(lightThemeDataProvider);
    final darkTheme = ref.watch(darkThemeDataProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Movie Explorer',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode, 
      navigatorKey: navigatorKey,
      builder: (context,child){
        return ConnectivityWrapper(
          navigatorKey: navigatorKey,
          child: child!,
        );
      },
      home: Scaffold(
        body: IndexedStack(
          index: ref.watch(pageIndexProiver),
          children: [
            HomePage(),
            SearchPage(),
            Watchlist(),
            PorfilePage()
          ],
        ),

        bottomNavigationBar: ButtonNavigation(),
      ),
      
    );
  }
}



=======


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/Screens/home_page.dart';
import 'package:movie_explorer/Screens/porfile_page.dart';
import 'package:movie_explorer/Screens/search.dart';
import 'package:movie_explorer/Screens/watchlist.dart';
import 'package:movie_explorer/widgets/button_nav.dart';
import 'package:movie_explorer/widgets/connectivity_wrapper.dart';
import '../theme/theme_providers.dart';


final navigatorKey = GlobalKey<NavigatorState>();
/*
void main() {
  runApp(ProviderScope(child: MovieExplorerApp()));
}
*/
void main() async{

  runApp(ProviderScope(child: MovieExplorerApp()));
  
}





class MovieExplorerApp extends ConsumerWidget {
  const MovieExplorerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // These two rebuild only when the selected palette changes.
    final lightTheme = ref.watch(lightThemeDataProvider);
    final darkTheme = ref.watch(darkThemeDataProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Movie Explorer',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode, 
      navigatorKey: navigatorKey,
      builder: (context,child){
        return ConnectivityWrapper(
          navigatorKey: navigatorKey,
          child: child!,
        );
      },
      home: Scaffold(
        body: IndexedStack(
          index: ref.watch(pageIndexProiver),
          children: [
            HomePage(),
            SearchPage(),
            Watchlist(),
            PorfilePage()
          ],
        ),

        bottomNavigationBar: ButtonNavigation(),
      ),
      
    );
  }
}



>>>>>>> origin/main
