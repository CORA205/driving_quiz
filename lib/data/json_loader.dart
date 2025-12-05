import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import '../models/q_mod.dart';


Future<List<Question>> loadQuestions() async {
  String jsonString = await rootBundle.loadString('assets/qcm.json');
  List<dynamic> jsonList = json.decode(jsonString);
  return jsonList.map((json) => Question.fromJson(json)).toList();
}
