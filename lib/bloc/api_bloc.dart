//Used For Bloc logic


import 'package:api_task_using_bloc/bloc/bloc_event.dart';
import 'package:api_task_using_bloc/data/services/api_service.dart';
import 'package:bloc/bloc.dart';
import 'bloc_state.dart';


class ApiBloc extends Bloc<BlocEvent,BlocState>{

  final ApiService apiService;

  ApiBloc(this.apiService):super(ApiInitial())  {

    on<FeachData>((event,emit) async {
      emit(ApiLoading());

      try{
        final getData=await apiService.getData();
        emit(ApiLoaded(data: getData));

      }catch(e){
        emit(ApiError(e.toString()));
      }
  });

    on<CreatePost>((createdPostEvent,emit) async {

      emit(ApiLoading());

      try{
        final createdPost=await apiService.createPost(createdPostEvent.apiModel);
        emit(PostCreate(apiModel: createdPost));
      }catch(e){
        emit(ApiError(e.toString()));
      }
    });

    on<DeletePost>((deletePostEvent,emit) async {

      emit(ApiLoading());

      try{
        await apiService.deletePost(deletePostEvent.id);
        emit(PostDelete(id: deletePostEvent.id));
      }catch(e){
        emit(ApiError(e.toString()));
      }
    });

  }

}