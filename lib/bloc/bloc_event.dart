//Used for (Get,Post,Put,Delete) Event

import 'package:api_task_using_bloc/data/model/api_model.dart';

abstract class BlocEvent {}

class FeachData extends BlocEvent{}
class CreatePost extends BlocEvent{
final ApiModel apiModel;

  CreatePost({required this.apiModel});

}

class DeletePost extends BlocEvent{
  final int id;

  DeletePost({required this.id});

}