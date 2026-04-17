
import 'package:tailor_project/db/database_helper.dart';
import 'package:tailor_project/screens/update_customer_screen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';




class ListCustomerScreen extends StatefulWidget {
  const ListCustomerScreen({super.key});

  @override
  State<ListCustomerScreen> createState() => _ListCustomerScreenState();
}

class _ListCustomerScreenState extends State<ListCustomerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Costumers List'),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>
        (future: DatabaseHelper.instance.getAllCustomers(),
          builder: (context, snapshot){




            if( snapshot.hasData){
              // return Center(child: Text(snapshot.data!.length.toString()));


              List<Map<String, dynamic>> customers = snapshot.data!;

              if( customers.isEmpty){
                return Center(child: Text('No Records Yet'),);
              }

              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                    itemCount: customers.length,
                    itemBuilder: (context, index){

                      Map<String, dynamic> customer = customers[index];

                      return Card(
                        color: Colors.amber[100],
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: .start,
                            spacing: 16,
                            children: [
                              Text('Id: ${customer['id']}'),
                              Text('Name: ${customer['name']}'),
                              Text('Dress: ${customer['dress']}'),
                              Text('Status: ${customer['dress']}'),
                              Text('Mob: ${customer['mobile'] ?? "NA"}'),

                              Row(
                                spacing: 16,
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          foregroundColor: Colors.white
                                      ),

                                      onPressed: (){

                                        // show a confirm dialog
                                        // if yes, then delete

                                        showDialog(context: context, builder: (context){
                                          return AlertDialog(
                                            title: Text('Confirmation'),
                                            content: Text('Are you sure to delete ${customer["name"]}'),
                                            actions: [
                                              TextButton(onPressed: (){
                                                Navigator.of(context).pop();

                                              }, child: Text('No')),
                                              TextButton(onPressed: () async {
                                                Navigator.of(context).pop();

                                                int deleted = await DatabaseHelper.instance.deleteCustomer(customer['id']);
                                                if( deleted > 0 ){
                                                  setState(() {

                                                  });
                                                  Fluttertoast.showToast(msg: 'Deleted');
                                                }else{
                                                  Fluttertoast.showToast(msg: 'Failed');

                                                }

                                              }, child: Text('Yes')),
                                            ],
                                          );

                                        });
                                      },
                                      label: Text('Delete'),
                                      icon: Icon(Icons.delete,),
                                    ),
                                  ),

                                  Expanded(
                                    child: ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green,
                                          foregroundColor: Colors.white
                                      ),

                                      onPressed: () async {

                                        bool? result = await Navigator.of(context).push(MaterialPageRoute(builder: (context){
                                          return UpdateCustomerScreen(customer: customer);
                                        }));

                                        if( result != null && result == true ){
                                          setState(() {

                                          });
                                        }else{
                                          Fluttertoast.showToast(msg: 'Not updated');
                                        }
                                      },
                                      label: Text('Update'),
                                      icon: Icon(Icons.edit),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      );

                    }),
              );

            }else{
              return Center(child: CircularProgressIndicator());
            }
          }),
    );
  }
}