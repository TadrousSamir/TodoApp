import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/secure_storage.dart';
import '../add_task_screen/add_task_controller.dart';
import '../add_task_screen/add_task_screen.dart';
import '../auth/test_login_screen.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put(TaskController());

  static const List<Color> _cardColors = [
    Color(0xFFB5D4F4), // أزرق
    Color(0xFFFAC775), // أمبر
    Color(0xFFCDE8C8), // أخضر
    Color(0xFFF4C0D1), // وردي
    Color(0xFFCECBF6), // بنفسجي
    Color(0xFFF0997B), // كورال
  ];

  static const List<Color> _cardTextColors = [
    Color(0xFF042C53),
    Color(0xFF412402),
    Color(0xFF173404),
    Color(0xFF4B1528),
    Color(0xFF26215C),
    Color(0xFF4A1B0C),
  ];

  static const List<Color> _cardSubtextColors = [
    Color(0xFF185FA5),
    Color(0xFF854F0B),
    Color(0xFF3B6D11),
    Color(0xFF993556),
    Color(0xFF534AB7),
    Color(0xFF993C1D),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1E),
        elevation: 0,
        title: const Text(
          'MY TASKS',
          style: TextStyle(
            color: Color(0xFF888888),
            fontSize: 20,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.logout_rounded,
              color: Color(0xFF888888),
              size: 20,
            ),
            onPressed: () async {
              final storage = SecureStorageService();
              await storage.deleteUid();
              Get.offAll(() => LoginScreen());
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Obx(() {
        if (controller.tasks.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8E7E3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.task_alt_rounded,
                    color: Color(0xFFAAAAAA),
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'No tasks yet',
                  style: TextStyle(
                    color: Color(0xFF888888),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.tasks.length,
          itemBuilder: (context, index) {
            final task = controller.tasks[index];
            final colorIndex = index % _cardColors.length;
            final bgColor = _cardColors[colorIndex];
            final titleColor = _cardTextColors[colorIndex];
            final subtitleColor = _cardSubtextColors[colorIndex];

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: CircleAvatar(
                    radius: 18,
                    backgroundColor: subtitleColor,
                    child: const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  title: Text(
                    task['title'],
                    style: TextStyle(
                      color: titleColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                  // subtitle: Text(
                  //   task['subtitle'] ?? 'Tap to view',
                  //   style: TextStyle(
                  //     color: subtitleColor,
                  //     fontSize: 12,
                  //   ),
                  // ),
                  trailing: IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: subtitleColor,
                      size: 18,
                    ),
                    onPressed: () => controller.deleteTask(task.id),
                  ),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddTaskScreen()),
        backgroundColor: const Color(0xFF1C1C1E),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}