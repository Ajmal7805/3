import 'package:flutter/material.dart';
import 'package:flutter_application_7/screens/addtofirebase.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Addtofirebase();
              },
            ),
          );
        },
        child: Icon(Icons.ad_units),
      ),
    );
  }
}
