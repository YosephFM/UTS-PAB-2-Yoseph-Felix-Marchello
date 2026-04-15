import 'package:employee_yoseph/services/employee_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  
  final TextEditingController _controller = TextEditingController();
  final EmployeeService _employeeService = EmployeeService();  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(child: TextField(controller: _controller,decoration: const InputDecoration(hintText: 'masukan nama '),
              ),
              ),
              IconButton(icon: const Icon(Icons.add),
              onPressed: (){
                _employeeService.addEmployee(_controller.text);
              },)
            ],
          ),
          ),
          

      ],
    );
  }
}