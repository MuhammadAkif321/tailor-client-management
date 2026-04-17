class Customer {
  //data members/ Fields

  String idf;
  String namef;
  String dressf;
  String statusf;
  String? mobilef;

// constructor
  Customer({
    required this.idf,
    required this.namef,
    required this.dressf,
    required this.statusf,
    this.mobilef,
});

  // toMap
  // will convert Student object to Map
  Map<String,String?> toMap(){

    Map< String,String?> cstmr = {
      'id'  : idf,
      'name' : namef,
      'dress' : dressf,
      'status' : statusf,
      'mobile' : mobilef,
    };
    return cstmr;
  }


}