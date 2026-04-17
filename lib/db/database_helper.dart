

// all interactions with DB
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/customer.dart';

class DatabaseHelper {

  // Boiler Plate code

  // database
  // singleton ( Design Patterns )
  DatabaseHelper._privateConstructor(); // Name constructor to create instance of database
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  // getter for database

  Future<Database> get database async {
    _database ??= await initializeDatabase();
    return _database!;
  }

  Future<Database> initializeDatabase() async {
    // Get the directory path for both Android and iOS
    // to store database

    Directory directory = await getApplicationDocumentsDirectory();
    String path = '${directory.path}/metapi.db';

    // open/ create database at a given path
    var customersDatabase = await openDatabase(
      path,
      version: 1,
      onCreate: _createDb,
    );

    return customersDatabase;
  }

  void _createDb(Database db, int newVersion) async {
    await db.execute('''Create TABLE tbl_customer (
                  id TEXT PRIMARY KEY,
                  name TEXT NOT NULL,
                  dress TEXT NOT NULL,
                  status TEXT NOT NULL,
                  mobile TEXT
                   );
    ''');
  }

  // Save Student
  // method
  Future<int> saveCustomerToDB( Customer customer ) async {

    Database database = await this.database;




    int result2 = await database.insert('tbl_customer', customer.toMap());
    return result2;
  }


  Future<List<Map<String, dynamic>>> getAllCustomers() async {

    // get all Customers from Database table
    Database database = await this.database;


    return await database.query('tbl_customer', orderBy: "name DESC");
  }

  Future<int> deleteCustomer( String id) async {
    Database database = await this.database;

    return await database.rawDelete('DELETE FROM tbl_customer where id=?', [id]);
  }


  // Save Student
  // method
  Future<int> updateCustomerToDB( Customer customer ) async {

    Database database = await this.database;



    Map<String, dynamic> customerMap = customer.toMap();

    customerMap.remove('id');

    int result = await database.update('tbl_customer', customerMap, where: 'id=?', whereArgs: [customer.idf]);

    return result;
  }
}