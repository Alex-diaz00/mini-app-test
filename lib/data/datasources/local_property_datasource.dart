import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/property_model.dart';

abstract class LocalPropertyDataSource {
  Future<List<PropertyModel>> getProperties();
}

class LocalPropertyDataSourceImpl implements LocalPropertyDataSource {
  @override
  Future<List<PropertyModel>> getProperties() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/json/data.json',
      );
      final List<dynamic> jsonList = json.decode(jsonString);

      return jsonList.map((json) => PropertyModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load properties: $e');
    }
  }
}
