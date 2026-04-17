import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:tailor_project/models/customer.dart';
import 'package:tailor_project/screens/list_customer_screen.dart';

import '../db/database_helper.dart';

class AddCustomerScreen extends StatefulWidget {
  const AddCustomerScreen({super.key});

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  var idC = TextEditingController();
  var nameC = TextEditingController();
  var mobileC = TextEditingController();
  var dressC = TextEditingController();
  var statusC = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text("Add customer Screen"),
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: idC,
                keyboardType: .number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "enter Customer ID",
                  prefixIcon: Icon(Icons.badge)
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: nameC,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "enter Customer Name",
                    prefixIcon: Icon(Icons.person)
                ),
              ),
            ),


            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: dressC,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "enter Dress Type",
                    prefixIcon: Icon(Icons.style)
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: statusC,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "enter order status",
                    prefixIcon: Icon(Icons.label),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: mobileC,

                keyboardType: .phone,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "enter Phone Number",
                    prefixIcon: Icon(Icons.phone)
                ),
              ),
            ),


            SizedBox(height: 30,),

            ElevatedButton(onPressed: ()async{
              String id = idC.text.trim();
              String name = nameC.text.trim();
              String mobile = mobileC.text.trim();
              String dress = dressC.text.trim();
              String status = statusC.text.trim();

              if(id.isEmpty){
                Fluttertoast.showToast(msg: "Provide Customer Id");
                return;
              }

              if(name.isEmpty){
                Fluttertoast.showToast(msg: "Please provide customer name");
                return;
              }

              if (dress.isEmpty){
                Fluttertoast.showToast(msg: "provide customer dress type");
                return;
              }

              if (status.isEmpty){
                Fluttertoast.showToast(msg: "provide customer status");
                return;
              }

              Customer customer = Customer(idf: id, namef: name, dressf: dress, statusf: status, mobilef: mobile);

              Map<String, String?> cstmrMap = {
                'id': '123',
                'name': 'Test',
                'dress': 'shalwar',
                'status': 'pending',
                'mobile': null,
              };
              // Send this customer to DB and insert in Table

              DatabaseHelper dbHelper = DatabaseHelper.instance;
              int result = await dbHelper.saveCustomerToDB(customer);

              if( result > 0 ){
                Fluttertoast.showToast(msg: 'Saved');

                // Todo: clear all textfields
                nameC.clear();
                idC.clear();
                dressC.clear();
                statusC.clear();
                mobileC.clear();

                // Todo: Navigate to student list page
                Navigator.of(context).push(MaterialPageRoute(builder: (context){
                  return ListCustomerScreen();
                }));


              }else{
                Fluttertoast.showToast(msg: 'Failed');

              }










            },style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),child: Text("Save")),

            SizedBox(height: 30,),

            ElevatedButton(onPressed: (){
              Navigator.of(context).push(MaterialPageRoute(builder: (context){
                return ListCustomerScreen();
              }));
            },style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                child: Text("View All")),

          ],
        ),
      ),
    );
  }
}









