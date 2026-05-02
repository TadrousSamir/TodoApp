import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../config/secure_storage.dart';

class TaskController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxList tasks = [].obs;

  final storage = SecureStorageService();

  @override
  void onInit() {
    super.onInit();
    _fetchTasks();
  }
  // Future<void> _fetchTasks() async {
  //   try {
  //     final data = await _firestore
  //         .collection('tasks')
  //         .where('uid', isEqualTo: uid)
  //         .get();
  //
  //     tasks.value = data.docs;
  //
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to fetch tasks');
  //   }
  // }

  Future<void> _fetchTasks() async {
    final uid = await storage.getUid();

    _firestore
        .collection('tasks')
        .where('uid', isEqualTo: uid)
        .snapshots()
        .listen((snapshot) {
      tasks.value = snapshot.docs;
    });
  }

  Future<void> deleteTask(String id) async {
    print("test task id" + id);
    await _firestore.collection('tasks').doc(id).delete();
  }
}