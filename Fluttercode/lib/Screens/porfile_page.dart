<<<<<<< HEAD
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/theme/app_palette.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/theme/theme_providers.dart';

class PorfilePage extends StatelessWidget {
  const PorfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 50,),
              _Pfp(),
              SizedBox(height: 5,),
              Text("Alex warner", style: context.textStyles.displayLarge,),
              SizedBox(height: 5,),
              Text("AlexWarner123@gmail.com", style: context.textStyles.bodyMedium,),
              SizedBox(height: 15,),
              _Perference(),
              SizedBox(height: 15,),
             _About(),
              SizedBox(height: 15,),
              TextButton.icon(
                onPressed: (){
                  SystemNavigator.pop();
                },
                icon: Icon(Icons.logout),
                 style: TextButton.styleFrom(
                  iconColor: const Color.fromARGB(255, 194, 17, 4),
                  foregroundColor: const Color.fromARGB(255, 194, 17, 4)
                 ),
                label: Text("Log out", style: context.textStyles.bodyLarge)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pfp extends StatefulWidget {
  @override
  State<_Pfp> createState() => _PfpState();
}

class _PfpState extends State<_Pfp> {

  String pfp  = "";
  void randomPfp(){
    setState(() {
      int randoNum = Random().nextInt(2000); 
      pfp = "https://picsum.photos/seed/$randoNum/200/500";
    });
  }
  //const _Pfp({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => randomPfp(),
      child:CircleAvatar(
        radius: 60,
        backgroundImage: pfp.trim().isEmpty ? null : NetworkImage(pfp),
        child:pfp.trim().isEmpty ? Icon(Icons.account_circle, size: 50,):null),
      
    );
  }
}


class _Perference extends ConsumerStatefulWidget {
  @override
  ConsumerState<_Perference> createState() => __PerferenceState();
}

class __PerferenceState extends ConsumerState<_Perference> {
  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(themeModeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("  Perferences", style: context.textStyles.bodyLarge,),
        Container(
          width: double.infinity,
          
          decoration: BoxDecoration(
            color: context.customColors.chipUnselectedBackground,
            borderRadius: BorderRadius.circular(12)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Icon(Icons.language),
                title: Text("Language", style: context.textStyles.bodyLarge,),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("English", style :context.textStyles.bodyMedium,),
                    SizedBox(width: 5,),
                    Icon(Icons.arrow_forward_ios_rounded)
                  ],
                ),
              ),
              SizedBox(height: 7,),
              Divider(),
              SizedBox(height: 7,),
              ListTile(
                leading: Icon(Icons.mode_night_rounded),
                title: Text("Dark Mode"),
                trailing: Switch(
                  value: mode == ThemeMode.dark, 
                  onChanged: (_) => ref.read(themeModeProvider.notifier).toggle()),
              ),
              Divider(),
              SizedBox(height: 7,),
              
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text("App Theme", style: context.textStyles.bodyLarge,),
              ),
              SizedBox(height: 5,),
               Padding(
                 padding: const EdgeInsets.only(left: 20.0),
                 child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: _PaletteSwitcher()),
               ),
              SizedBox(height: 7,),

            ],
          ),
        )
      ],
    );
  }
}

class _PaletteSwitcher extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(appPaletteProvider);
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Wrap(
        spacing: 10,
        children: AppPalette.values.map((p) {
          final isSelected = p == current;
          return GestureDetector(
            onTap: () => ref.read(appPaletteProvider.notifier).setPalette(p),
            child: Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: p.previewColor,
                    shape: BoxShape.circle,
                    border: isSelected
                        ? Border.all(color: context.colors.onSurface, width: 2)
                        : null,
                  ),
                ),
                const SizedBox(height: 4),
                
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _About extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(" About", style: context.textStyles.bodyLarge,),
        Container(
          width: double.infinity,
          
          decoration: BoxDecoration(
            color: context.customColors.chipUnselectedBackground,
            borderRadius: BorderRadius.circular(12)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Icon(Icons.info_rounded),
                title: Text("App Version", style: context.textStyles.bodyLarge,),
                trailing: Text("V.1.3", style: context.textStyles.bodyLarge),
              ),
              SizedBox(height: 7,),
              Divider(),
              SizedBox(height: 7,),
              ListTile(
                leading: Icon(Icons.book_rounded),
                title: Text("Privacy Policy"),
                trailing: Icon(Icons.arrow_forward_ios_rounded)
                ),
              Divider(),
              SizedBox(height: 7,),
              ListTile(
                leading: Icon(Icons.privacy_tip_rounded),
                title: Text("Terms of Service"),
                trailing: Icon(Icons.arrow_forward_ios_rounded)
                ),
              

            ],
          ),
        )
      ],
    );
  }
=======
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_explorer/theme/app_palette.dart';
import 'package:movie_explorer/theme/app_theme.dart';
import 'package:movie_explorer/theme/theme_providers.dart';

class PorfilePage extends StatelessWidget {
  const PorfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 50,),
              _Pfp(),
              SizedBox(height: 5,),
              Text("Alex warner", style: context.textStyles.displayLarge,),
              SizedBox(height: 5,),
              Text("AlexWarner123@gmail.com", style: context.textStyles.bodyMedium,),
              SizedBox(height: 15,),
              _Perference(),
              SizedBox(height: 15,),
             _About(),
              SizedBox(height: 15,),
              TextButton.icon(
                onPressed: (){
                  SystemNavigator.pop();
                },
                icon: Icon(Icons.logout),
                 style: TextButton.styleFrom(
                  iconColor: const Color.fromARGB(255, 194, 17, 4),
                  foregroundColor: const Color.fromARGB(255, 194, 17, 4)
                 ),
                label: Text("Log out", style: context.textStyles.bodyLarge)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pfp extends StatefulWidget {
  @override
  State<_Pfp> createState() => _PfpState();
}

class _PfpState extends State<_Pfp> {

  String pfp  = "";
  void randomPfp(){
    setState(() {
      int randoNum = Random().nextInt(2000); 
      pfp = "https://picsum.photos/seed/$randoNum/200/500";
    });
  }
  //const _Pfp({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => randomPfp(),
      child:CircleAvatar(
        radius: 60,
        backgroundImage: pfp.trim().isEmpty ? null : NetworkImage(pfp),
        child:pfp.trim().isEmpty ? Icon(Icons.account_circle, size: 50,):null),
      
    );
  }
}


class _Perference extends ConsumerStatefulWidget {
  @override
  ConsumerState<_Perference> createState() => __PerferenceState();
}

class __PerferenceState extends ConsumerState<_Perference> {
  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(themeModeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("  Perferences", style: context.textStyles.bodyLarge,),
        Container(
          width: double.infinity,
          
          decoration: BoxDecoration(
            color: context.customColors.chipUnselectedBackground,
            borderRadius: BorderRadius.circular(12)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Icon(Icons.language),
                title: Text("Language", style: context.textStyles.bodyLarge,),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("English", style :context.textStyles.bodyMedium,),
                    SizedBox(width: 5,),
                    Icon(Icons.arrow_forward_ios_rounded)
                  ],
                ),
              ),
              SizedBox(height: 7,),
              Divider(),
              SizedBox(height: 7,),
              ListTile(
                leading: Icon(Icons.mode_night_rounded),
                title: Text("Dark Mode"),
                trailing: Switch(
                  value: mode == ThemeMode.dark, 
                  onChanged: (_) => ref.read(themeModeProvider.notifier).toggle()),
              ),
              Divider(),
              SizedBox(height: 7,),
              
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text("App Theme", style: context.textStyles.bodyLarge,),
              ),
              SizedBox(height: 5,),
               Padding(
                 padding: const EdgeInsets.only(left: 20.0),
                 child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: _PaletteSwitcher()),
               ),
              SizedBox(height: 7,),

            ],
          ),
        )
      ],
    );
  }
}

class _PaletteSwitcher extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(appPaletteProvider);
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Wrap(
        spacing: 10,
        children: AppPalette.values.map((p) {
          final isSelected = p == current;
          return GestureDetector(
            onTap: () => ref.read(appPaletteProvider.notifier).setPalette(p),
            child: Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: p.previewColor,
                    shape: BoxShape.circle,
                    border: isSelected
                        ? Border.all(color: context.colors.onSurface, width: 2)
                        : null,
                  ),
                ),
                const SizedBox(height: 4),
                
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _About extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(" About", style: context.textStyles.bodyLarge,),
        Container(
          width: double.infinity,
          
          decoration: BoxDecoration(
            color: context.customColors.chipUnselectedBackground,
            borderRadius: BorderRadius.circular(12)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Icon(Icons.info_rounded),
                title: Text("App Version", style: context.textStyles.bodyLarge,),
                trailing: Text("V.1.3", style: context.textStyles.bodyLarge),
              ),
              SizedBox(height: 7,),
              Divider(),
              SizedBox(height: 7,),
              ListTile(
                leading: Icon(Icons.book_rounded),
                title: Text("Privacy Policy"),
                trailing: Icon(Icons.arrow_forward_ios_rounded)
                ),
              Divider(),
              SizedBox(height: 7,),
              ListTile(
                leading: Icon(Icons.privacy_tip_rounded),
                title: Text("Terms of Service"),
                trailing: Icon(Icons.arrow_forward_ios_rounded)
                ),
              

            ],
          ),
        )
      ],
    );
  }
>>>>>>> origin/main
}