import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tugasakhir/app/modules/home/controller.dart';
import 'package:tugasakhir/app/core/utils/extensions.dart';

class DoingList extends StatelessWidget {
  final homeCtrl = Get.find<HomeController>();
  DoingList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => homeCtrl.doingTodos.isEmpty && homeCtrl.doneTodos.isEmpty
          ? Column(
              children: [
                SizedBox(height: 20.0.wp),
                Text(
                  'Add Task',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12.0.sp,
                  ),
                ),
              ],
            )
          : ListView(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              children: [
                ...homeCtrl.doingTodos.map(
                  (element) => Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 3.0.wp,
                      horizontal: 5.0.wp,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Checkbox
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: Checkbox(
                            fillColor: MaterialStateProperty.resolveWith(
                              (states) => Colors.transparent,
                            ),
                            value: element['done'],
                            onChanged: (value) {
                              homeCtrl.doneTodo(element['title']);
                            },
                          ),
                        ),
                        SizedBox(width: 3.0.wp),

                        // Task title & optional deadline
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                element['title'],
                                style: TextStyle(
                                  fontSize: 11.0.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (element.containsKey('deadline') &&
                                  element['deadline'] != null)
                                Padding(
                                  padding: EdgeInsets.only(top: 1.0.wp),
                                  child: Text(
                                    _formatDeadline(element['deadline']),
                                    style: TextStyle(
                                      color: Colors.redAccent,
                                      fontSize: 9.0.sp,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ).toList(),

                // Divider if needed
                if (homeCtrl.doingTodos.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
                    child: const Divider(thickness: 2),
                  ),
              ],
            ),
    );
  }

  // Format deadline string to readable form
  String _formatDeadline(String isoString) {
    try {
      final date = DateTime.parse(isoString).toLocal();
      return 'Deadline: ${DateFormat('HH:mm - dd MMM yyyy').format(date)}';
    } catch (e) {
      return 'Deadline: Invalid date';
    }
  }
}
