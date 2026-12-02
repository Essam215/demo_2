class RegistrationModel {
  bool status;
  String message;
  Map? data;

  RegistrationModel({required this.status, required this.message, this.data});

  factory RegistrationModel.fromJSon(Map<String, dynamic> json) {
    return RegistrationModel(
      status: json["status"],
      message: json["message"],
      data: json["data"],
    );
  }
}
