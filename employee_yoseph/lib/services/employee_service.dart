import 'package:firebase_database/firebase_database.dart';

class EmployeeService {
  final DatabaseReference _database
  = FirebaseDatabase.instance.ref().child('tambah_karyawan_screen');

  Stream<Map<String, dynamic>> getemployeedata(){
    return _database.onValue.map((event){
      final Map<String,String>employee ={};
      DataSnapshot snapshot = event.snapshot;
      if(snapshot.value != null){
        Map<dynamic,dynamic>values = snapshot.value as Map<dynamic,dynamic>;
        values.forEach((key,value){
          employee[key] = value['name']as String;
          employee[key] = value['jabatan'] as String;
        });
      }
      return employee;
    });
  }
  void addEmployee(String name){
    _database.push().set({'name':name});
  }
  
}

