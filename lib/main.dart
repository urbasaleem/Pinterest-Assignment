import 'package:material_ui/material_ui.dart';
import 'package:pinterest/signup.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        //
        colorScheme: .fromSeed(seedColor: Colors.blue),
      ),
      home: Signup(),
    );
  }
}
