import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  String? uid;
  String? email;

  UserModel({this.uid, this.email});

  UserModel.fromFirebase(User user) {
    uid = user.uid;
    email = user.email;
  }
}
