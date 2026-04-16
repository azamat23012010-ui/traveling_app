import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:traveling_app/models/mountain_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static final String mountainUrl =
      'https://mountain-api1.p.rapidapi.com/api/mountains/';
  static final String rapidKey =
      '43515ea0e0msh36418637c8ad649p1a359djsn300aec645c79';
  static Future<List<MountainModel>> getAllMountains() async {
    try {
      final response = await http.get(
        Uri.parse(mountainUrl),
        headers: {'x-rapidapi-key': rapidKey},
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((index) => MountainModel.fromJson(index)).toList();
      } else {
        throw HttpException(response.body);
      }
  
    } on SocketException catch (_) {
      throw SocketException(
        'No Internet connection please check your Internet !',
      );
    } on TimeoutException catch (_) {
      throw TimeoutException('Server maybe down or check your Internet !');
    } on HttpException catch (_) {
      throw HttpException('Something went wrong !');
    } catch (e) {
      throw Exception('Something went wrong ! $e');
    }
  }
}
