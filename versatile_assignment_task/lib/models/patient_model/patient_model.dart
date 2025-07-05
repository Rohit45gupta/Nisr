class PatientModel {
  String? name;
  String? imageUrl;
  int? age;
  bool? isEmergency;
  String? medicalCondition;
  double? latitude;
  double? longitude;
  String? hospitalName;

  PatientModel({
    this.name,
    this.age,
    this.isEmergency,
    this.medicalCondition,
    this.latitude,
    this.longitude,
    this.imageUrl,
    this.hospitalName,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age,
    'isEmergency': isEmergency,
    'medicalCondition': medicalCondition,
    'latitude': latitude,
    'longitude': longitude,
    "imageUrl":imageUrl,
    "hospitalName":hospitalName,

  };

  static PatientModel fromJson(Map<String, dynamic> json) => PatientModel(
    name: json['name'],
    imageUrl: json['imageUrl'],
    age: json['age'],
    isEmergency: json['isEmergency'],
    medicalCondition: json['medicalCondition'],
    latitude: json['latitude'],
    longitude: json['longitude'],
    hospitalName: json['hospitalName'],
  );
}
