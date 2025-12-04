import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_7/modalclass/Basicitems.dart';

Future <void> addbasicitemstofirebase(BasicItems items)async {

  Map<String, dynamic> datatosave =items.tomap();

 try {
     await FirebaseFirestore.instance.collection('Basic details').add(datatosave);
     log('SUCCESS: Item added to Firestore!');

 } catch (e) {
    log('ERROR adding item to Firestore: $e');
 }


}