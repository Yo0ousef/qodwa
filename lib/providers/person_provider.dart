import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PersonProvider with ChangeNotifier {
  List<Person> personsList = [];


  /// TODO:use single list for each request
  // List<Person> sa7abasList = [];
  // List<Person> tab3eenList = [];
  // List<Person> influencersList = [];
  bool isLoading = true;

  CollectionReference sa7aba = FirebaseFirestore.instance.collection('sa7aba');
  CollectionReference tab3een =
      FirebaseFirestore.instance.collection('tab3een');
  CollectionReference influencers =
      FirebaseFirestore.instance.collection('influencers');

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

  Future<List<Person>> getAllTab3een() async {
    try {
      QuerySnapshot querySnapshot = await tab3een.get();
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
      print("Error retrieving all Tab3een: $e");
    }
    return [];
  }

  Future<List<Person>> getAllInfluencers() async {
    try {
      QuerySnapshot querySnapshot = await influencers.get();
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
      print("Error retrieving all Influencers: $e");
    }
    return [];
  }
}
