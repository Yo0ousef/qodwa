import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PersonProvider with ChangeNotifier {
  List<Person> personsList = [];
  bool isLoading = true;

  CollectionReference sa7aba = FirebaseFirestore.instance.collection('sa7aba');

  Future<List<Person>> getAllSa7aba() async {
    try {
      QuerySnapshot querySnapshot = await sa7aba.get();
      isLoading = false;
      notifyListeners();
      return personsList = querySnapshot.docs
          .map((doc) => Person.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } on FirebaseException catch (e) {
      // Handle Firebase-specific exceptions
      print("Firebase error: ${e.message}");
      throw Exception("Failed to fetch users: ${e.message}");
    } catch (e) {
      print("Error retrieving all Sa7aba: $e");
    }
    return [];
  }
}
