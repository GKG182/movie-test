<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:movie_explorer/theme/app_theme.dart';

class SearchInput extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool perfixicon;
  final VoidCallback? onClear;
  const SearchInput({super.key, required this.controller, required this.focusNode, this.perfixicon = true,  this.onClear});

  @override
  State<SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<SearchInput> {
  bool isEmpty = false;
  @override
  void initState() {
    widget.controller.text.trim().isEmpty ? setState(() {
      isEmpty = true;
    }):setState(() {
      isEmpty = false;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
            onChanged: (value) {
                setState(() {
                  isEmpty = value.trim().isEmpty;
                });
              
            },
            controller: widget.controller,
            focusNode:widget.focusNode ,
            decoration: InputDecoration(
              fillColor: context.customColors.badgeBackground,
              filled: true,
              prefixIcon:widget.perfixicon? Icon(Icons.search):null,
              suffixIcon:widget.perfixicon? !isEmpty ? IconButton(icon:  Icon(Icons.clear, size: 20,), onPressed:widget.onClear ) : null: null,
              hint: Text("Search movies....", style: context.theme.textTheme.bodyMedium,),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: context.colors.onPrimary)),
              disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: context.colors.onPrimary)),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: context.colors.onPrimary)
              )
            ),
          );
  }
=======
import 'package:flutter/material.dart';
import 'package:movie_explorer/theme/app_theme.dart';

class SearchInput extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool perfixicon;
  final VoidCallback? onClear;
  const SearchInput({super.key, required this.controller, required this.focusNode, this.perfixicon = true,  this.onClear});

  @override
  State<SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<SearchInput> {
  bool isEmpty = false;
  @override
  void initState() {
    widget.controller.text.trim().isEmpty ? setState(() {
      isEmpty = true;
    }):setState(() {
      isEmpty = false;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
            onChanged: (value) {
                setState(() {
                  isEmpty = value.trim().isEmpty;
                });
              
            },
            controller: widget.controller,
            focusNode:widget.focusNode ,
            decoration: InputDecoration(
              fillColor: context.customColors.badgeBackground,
              filled: true,
              prefixIcon:widget.perfixicon? Icon(Icons.search):null,
              suffixIcon:widget.perfixicon? !isEmpty ? IconButton(icon:  Icon(Icons.clear, size: 20,), onPressed:widget.onClear ) : null: null,
              hint: Text("Search movies....", style: context.theme.textTheme.bodyMedium,),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: context.colors.onPrimary)),
              disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: context.colors.onPrimary)),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: context.colors.onPrimary)
              )
            ),
          );
  }
>>>>>>> origin/main
}