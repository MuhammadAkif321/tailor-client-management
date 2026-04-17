import 'package:tailor_project/db/database_helper.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../models/customer.dart';

class UpdateCustomerScreen extends StatefulWidget {

  final Map<String, dynamic> customer;

  const UpdateCustomerScreen({super.key, required this.customer});

  @override
  State<UpdateCustomerScreen> createState() => _UpdateCustomerScreenState();
}

class _UpdateCustomerScreenState extends State<UpdateCustomerScreen> {

  var idC = TextEditingController();
  var nameC = TextEditingController();
  var dressC = TextEditingController();
  var statusC = TextEditingController();
  var mobileC = TextEditingController();

  @override
  void initState() {

    idC.text = widget.customer['id'];
    nameC.text = widget.customer['name'];
    dressC.text = widget.customer['dress'];
    statusC.text = widget.customer['status'];
    mobileC.text = widget.customer['mobile'];

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Update Customer'),
        ),
        body: SafeArea(child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: idC,
                  decoration: InputDecoration(
                    labelText: "Enter customer id",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge),

                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: nameC,

                  enabled: false,
                  decoration: InputDecoration(
                    labelText: "Enter customer name",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),

                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: dressC,
                  decoration: InputDecoration(
                    labelText: "Enter customer dress type",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.style),

                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller:statusC,
                  decoration: InputDecoration(
                    labelText: "Enter customer status",
                    border: OutlineInputBorder(),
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
                    labelText: "Enter your Mobile",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),

                  ),
                ),
              ),

              SizedBox(height: 20,),

              ElevatedButton(onPressed:() async{


                String name = nameC.text.trim();
                String mobile = mobileC.text.trim();
                String dress = dressC.text.trim();
                String status = statusC.text.trim();

                // Validations
                // Front End
                if( name.isEmpty){
                  // show Toast
                  Fluttertoast.showToast(msg: 'Please provide name');
                  return;
                }

                if( dress.isEmpty ){
                  Fluttertoast.showToast(msg: 'Please provide dress type');
                  return;
                }

                if( status.isEmpty){
                  Fluttertoast.showToast(msg: 'Please provide status');

                  return;
                }


                Customer customer = Customer(idf: idC.text, namef: name, dressf: dress, statusf: status, mobilef: mobile);

                int updated = await DatabaseHelper.instance.updateCustomerToDB(customer);

                if( updated > 0 ){
                  Fluttertoast.showToast(msg: 'Updated');
                  Navigator.of(context).pop(true);
                }else{
                  Fluttertoast.showToast(msg: 'Failed');

                }
              },style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
              ), child: Text("Update")),
              SizedBox(height: 20,),
            ],
          ),
        ))

    );
  }
}