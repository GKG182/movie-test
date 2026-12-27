<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final pageIndexProiver = StateProvider<int>((ref) => 0);
class ButtonNavigation extends ConsumerWidget {
  const ButtonNavigation({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(pageIndexProiver);
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) => ref.read(pageIndexProiver.notifier).state = value,
      destinations: [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.search), selectedIcon: Icon(Icons.search), label: 'Search',),
        NavigationDestination(icon: Icon(Icons.bookmark_outline), selectedIcon: Icon(Icons.bookmark), label: 'Watchlist'),
        NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
      ]);
  }
=======
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final pageIndexProiver = StateProvider<int>((ref) => 0);
class ButtonNavigation extends ConsumerWidget {
  const ButtonNavigation({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(pageIndexProiver);
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) => ref.read(pageIndexProiver.notifier).state = value,
      destinations: [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.search), selectedIcon: Icon(Icons.search), label: 'Search',),
        NavigationDestination(icon: Icon(Icons.bookmark_outline), selectedIcon: Icon(Icons.bookmark), label: 'Watchlist'),
        NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
      ]);
  }
>>>>>>> origin/main
}