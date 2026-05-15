class AddressModel {
  final String type; // Home, Office
  final String doorNo;
  final String street;
  final String area;
  final String city;
  final String pincode;

  AddressModel({
    required this.type,
    required this.doorNo,
    required this.street,
    required this.area,
    required this.city,
    required this.pincode,
  });

  Map<String, dynamic> toJson() => {
        "type": type,
        "doorNo": doorNo,
        "street": street,
        "area": area,
        "city": city,
        "pincode": pincode,
      };

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      type: json["type"],
      doorNo: json["doorNo"],
      street: json["street"],
      area: json["area"],
      city: json["city"],
      pincode: json["pincode"],
    );
  }

  String get fullAddress =>
      "$doorNo, $street, $area, $city - $pincode";
}