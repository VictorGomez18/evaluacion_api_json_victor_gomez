import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/post.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<User>> getUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));
    
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => User.fromJson(json)).toList();
    } else {
      throw Exception('Fallo al momento de cargar los usuarios');
    }
  }

  Future<List<Post>> getPostsByUser(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/posts?userId=$userId'));
    
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception('Fallo al momento de cargar las publicaciones');
    }
  }

  Future<Post> getPostDetail(int postId) async {
    final response = await http.get(Uri.parse('$baseUrl/posts/$postId'));
    
    if (response.statusCode == 200) {
      Map<String, dynamic> data = json.decode(response.body);
      return Post.fromJson(data);
    } else {
      throw Exception('Fallo al momento de cargar los detalles de la publicacion');
    }
  }
}