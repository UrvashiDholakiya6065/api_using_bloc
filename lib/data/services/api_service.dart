//Used for (Get,Post,Put,Delete)

import 'dart:convert';

import 'package:api_task_using_bloc/core/constants/api_constants.dart';
import 'package:api_task_using_bloc/data/model/api_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<ApiModel>> getData() async {
    final response = await http.get(
      Uri.parse(ApiConstants.baseUrl + ApiConstants.posts),
    );
    print(
      "Get response status code in get api :::::::::::${response.statusCode}",
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => ApiModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load data");
    }
  }

  Future<ApiModel> createPost(ApiModel model) async {
    final response = await http.post(
      Uri.parse(ApiConstants.baseUrl + ApiConstants.posts),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(model.toJson()),

    );
    print(
      "Post Created response status code in post api :::::::::::${response.statusCode}",
    );
    print(
      "Post Created response Body  :::::::::::${response.body}",
    );
    if (response.statusCode == 201) {
      return ApiModel.fromJson(jsonDecode(response.body));
    }else{
      return     throw Exception("Failed to create post");
    }
  }

  Future<void> deletePost(int id) async {
    final response = await http.delete(
      Uri.parse('${ApiConstants.baseUrl + ApiConstants.posts}/$id'),
      headers: {'Content-Type': 'application/json'},

    );
    print(
      "deleted response status code in delete api :::::::::::${response.statusCode}",
    );
    print(
      "deleted response Body  :::::::::::${response.body}",
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to delete post');
    }
  }
}
