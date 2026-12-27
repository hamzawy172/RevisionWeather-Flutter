class Authmodel {
  String mssage;
  bool status;

  Authmodel({required this.mssage, required this.status});

  factory Authmodel.fromjson(Map<String, dynamic> json) {
    return Authmodel(mssage: json["message"], status: json["status"]);
  }
}
