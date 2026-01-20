//Used for changed state
import 'package:api_task_using_bloc/data/model/api_model.dart';

abstract class BlocState {}

class ApiInitial extends BlocState {}
class ApiLoading extends BlocState {}

class ApiLoaded extends BlocState {
  final List<ApiModel> data;
  ApiLoaded({required this.data});
}
class PostCreate extends BlocState{
  final ApiModel apiModel;
  PostCreate({required this.apiModel});
}

class PostDelete extends BlocState{
  final int id;
  PostDelete({required this.id});
}

class ApiError extends BlocState {
  final String message;
  ApiError(this.message);
}
