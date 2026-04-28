import 'package:flutter/material.dart';
import '../vm/add_vm.dart';
import '../repo/task_repo.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final _vm = AddVM(TaskRepo());
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _vm.addListener(() {
      if (mounted) setState(() {});
    });
  }

  void _onSave() {
    _vm.add(_ctrl.text);
    if (_vm.st.isOk) {
      _ctrl.clear(); 
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = _vm.st;
    return Scaffold(
      appBar: AppBar(title: const Text("Добавить задание")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _ctrl,
              decoration: const InputDecoration(hintText: "Название задачи"),
            ),
            if (!s.isInit) ...[
              const SizedBox(height: 10),
              Text(
                s.isOk ? "Сохранено!" : "Введите название",
                style: TextStyle(color: s.isOk ? Colors.green : Colors.red),
              ),
            ],
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onSave,
                child: const Text("Сохранить"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}