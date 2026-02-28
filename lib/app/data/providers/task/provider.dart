import 'dart:convert';

import 'package:get/get.dart';
import 'package:tugasakhir/app/core/utils/keys.dart';
import 'package:tugasakhir/app/data/models/task.dart';
import 'package:tugasakhir/app/data/services/storage/services.dart';

class TaskProvider{
  final _storage = Get.find<StorageService>();

//tasks': [
  //title': 'Work',
  //olor': '#ff123456',
  //con': '0xe123'}
//


  List<Task> readTasks(){
    var tasks = <Task> [];
    jsonDecode(_storage.read(taskKey).toString())
      .forEach((e) => tasks.add(Task.fromJson(e)));
    return tasks;
  }
  
void writeTask(List<Task> tasks){
  _storage.write(taskKey, jsonEncode(tasks)); 
}

}