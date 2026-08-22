import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class ApiService {
  // Changed return type from Future<UserModel> to Future<List<UserModel>>
  Future<List<UserModel>> fetchAllUsers() async {
    final response = await http.get(Uri.parse('https://dummyjson.com/users'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      // DummyJSON returns all users inside a list mapped to the key 'users'
      final List<dynamic> usersJson = data['users'];

      // Map each JSON object into a UserModel and convert to a List
      return usersJson.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load all users');
    }
  }
}
