import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../config/secure_storage.dart';

class AddTaskController extends GetxController {
  final TextEditingController titleController = TextEditingController();
  final RxBool isLoading = false.obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final storage = SecureStorageService();

  Future<void> submitTask() async {
    final uid = await storage.getUid();

    final title = titleController.text.trim();
    if (title.isEmpty) return;

    isLoading.value = true;

    try {
      await _firestore.collection('tasks').add({
        'title': title,
        'uid': uid,
      });

      Get.back();

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to add task: $e',
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    super.onClose();
  }
}