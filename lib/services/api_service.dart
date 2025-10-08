import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/thread_model.dart';

class ApiService {
  String baseUrl = 'https://3c9c70cefb4e.ngrok-free.app/api';

  Future<List<ThreadModel>> getListThread() async {
    final url = '$baseUrl/posts';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body)['data'];
      return data.map((e) => ThreadModel.fromMap(e)).toList();
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<String> addThread(String title, String body) async {
    final url = '$baseUrl/posts';
    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'title': title, 'body': body}),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body)['message'];
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<String> deleteThread(int id) async {
    final url = '$baseUrl/posts/$id';
    final response = await http.delete(Uri.parse(url));
    if (response.statusCode == 200) {
      return json.decode(response.body)['message'];
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<String> editThread(ThreadModel thread) async {
    final url = '$baseUrl/posts/${thread.id}';
    final response = await http.put(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(thread.toMap()),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body)['message'];
    } else {
      throw Exception('Failed to load data');
    }
  }
}
