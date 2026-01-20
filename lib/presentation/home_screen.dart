import 'package:api_task_using_bloc/bloc/bloc_event.dart';
import 'package:api_task_using_bloc/bloc/bloc_state.dart';
import 'package:api_task_using_bloc/data/model/api_model.dart';
import 'package:api_task_using_bloc/presentation/widgets/simmer_loader.dart';
import 'package:api_task_using_bloc/utils/bloc_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../bloc/api_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key,});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<ApiBloc>(context);
    bloc.add(FeachData());
    return Scaffold(
      appBar: AppBar(
        title: Text("Api"),

      ),
      body: StreamBuilder<BlocState>(
        stream: bloc.stream,
        builder: (context, snapshot) {
          final state = snapshot.data;

          if(state is ApiLoading){
            return ShimmerLoader();
          }


          if (state is ApiLoaded) {
            final posts = state.data;

            return ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return ListTile(
                  title: Text(post.id.toString()),
                  subtitle: Text(post.body),
                  trailing: IconButton(
                    icon: Icon(CupertinoIcons.delete),
                    onPressed: () {


                      bloc.add(DeletePost(id: post.id));
                      print("Deleting post id: ${post.id}");

                    },
                  ),
                );
              },
            );

          }

          return const SizedBox();

        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        bloc.add(CreatePost(apiModel: ApiModel(userId: 5, id: 101, title: 'testing', body: 'content type life cycle')));
      },child: Icon(Icons.add),),
    );
  }
}
