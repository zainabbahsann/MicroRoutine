
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  // Firebase Firestore instance
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Currently logged-in user
  String get _userId {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('No user is currently logged in.');
    }

    return user.uid;
  }

  // Reference to the current user's goals collection
  CollectionReference<Map<String, dynamic>> get _goalsCollection {
    return _db
        .collection('users')
        .doc(_userId)
        .collection('goals');
  }

  // 1. Add a new goal
  Future<String> addGoal(Map<String, dynamic> goalData) async {
    final docRef = await _goalsCollection.add({
      ...goalData,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return docRef.id;
  }

  // 2. Get all goals as a real-time stream
  Stream<List<Map<String, dynamic>>> getGoals() {
    return _goalsCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return {
          ...doc.data(),
          'id': doc.id,
        };
      }).toList();
    });
  }

  // 3. Update a goal
  Future<void> updateGoal(
      String goalId,
      Map<String, dynamic> updatedData,
      ) async {
    await _goalsCollection.doc(goalId).update({
      ...updatedData,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // 4. Delete a goal
  Future<void> deleteGoal(String goalId) async {
    await _goalsCollection.doc(goalId).delete();
  }

  // 5. Update completion status of a goal
  Future<void> updateGoalCompletion(
      String goalId,
      bool isCompleted,
      ) async {
    await _goalsCollection.doc(goalId).update({
      'completed': isCompleted,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // 6. Update completion status of a micro-step
  Future<void> updateMicroStep(
      String goalId,
      List<dynamic> steps,
      ) async {
    await _goalsCollection.doc(goalId).update({
      'steps': steps,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
