<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:movie_explorer/theme/app_theme.dart';

class ExpandedText extends StatefulWidget {
  final String text;
  const ExpandedText({super.key, required this.text});

  @override
  State<ExpandedText> createState() => _ExpandedTextState();
}

class _ExpandedTextState extends State<ExpandedText> {
  bool expanded = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(widget.text,
        maxLines: expanded ? null : 3,
        overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
        style: context.textStyles.bodyMedium,
        ),
        SizedBox(height: 5,),
        TextButton.icon(onPressed: (){
          setState(() {
            expanded = !expanded;
          });
          
        },
        icon: Icon(expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down), 
        label:expanded ? Text("Read Less") : Text("Read More"))
      ],
    );
  }
=======
import 'package:flutter/material.dart';
import 'package:movie_explorer/theme/app_theme.dart';

class ExpandedText extends StatefulWidget {
  final String text;
  const ExpandedText({super.key, required this.text});

  @override
  State<ExpandedText> createState() => _ExpandedTextState();
}

class _ExpandedTextState extends State<ExpandedText> {
  bool expanded = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(widget.text,
        maxLines: expanded ? null : 3,
        overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
        style: context.textStyles.bodyMedium,
        ),
        SizedBox(height: 5,),
        TextButton.icon(onPressed: (){
          setState(() {
            expanded = !expanded;
          });
          
        },
        icon: Icon(expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down), 
        label:expanded ? Text("Read Less") : Text("Read More"))
      ],
    );
  }
>>>>>>> origin/main
}