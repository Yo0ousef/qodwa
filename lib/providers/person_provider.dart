import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:cloud_firestore/cloud_firestore.dart';



class PersonProvider with ChangeNotifier {
  // var isMaleSelectedProvider = StateProvider<bool>((ref) => true);
  List<Person> personsList = [];
  /// TODO:use single list for each request
  // List<Person> sa7abasList = [];
  // List<Person> tab3eenList = [];
  // List<Person> influencersList = [];
  bool isLoading = true;
  bool _isMaleSelected = true;
  bool get isMaleSelected => _isMaleSelected;

  set isMaleSelected(bool value) {
    if (_isMaleSelected != value) {
      _isMaleSelected = value;
      notifyListeners(); // Notifies listeners about the change
    }
  }

  // CollectionReference sa7aba = FirebaseFirestore.instance.collection('sa7aba');
  Query<Map<String, dynamic>> sa7aba = FirebaseFirestore.instance.collection('sa7aba').orderBy('id');
  // CollectionReference tab3een =FirebaseFirestore.instance.collection('tab3een');
  Query<Map<String, dynamic>> tab3een = FirebaseFirestore.instance.collection('tab3een').orderBy('id');
  // CollectionReference influencers = FirebaseFirestore.instance.collection('influencers');
  Query<Map<String, dynamic>> influencers = FirebaseFirestore.instance.collection('influencers').orderBy('id');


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
  void filterSa7aba (String gender){
    personsList = personsList.where((person) => person.gender == gender).toList();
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

