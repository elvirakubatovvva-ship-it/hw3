import 'package:flutter/material.dart';
import '../repo/task_repo.dart';
import 'add_state.dart';

class AddVM extends ChangeNotifier {
  final TaskRepo repo;
  AddVM(this.repo);

  AddState _st = AddState(true, false);
  AddState get st => _st;

  void add(String txt) {
    if (txt.isEmpty) {
      _st = AddState(false, false); 
    } else {
      repo.save(txt);
      _st = AddState(false, true);  
    }
    notifyListeners();
  }
}