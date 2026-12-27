<<<<<<< HEAD

String convertTime(int min){
  final hour = min ~/ 60;
  final mintue = min % 60;
 
  return "$hour hr ${mintue.toString().padLeft(2,'0')} min";
=======

String convertTime(int min){
  final hour = min ~/ 60;
  final mintue = min % 60;
 
  return "$hour hr ${mintue.toString().padLeft(2,'0')} min";
>>>>>>> origin/main
}