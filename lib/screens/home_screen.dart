import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../components/dialog_box.dart';
import '../components/todo_tile.dart';
import '../cubits/todo_cubit.dart';
import '../models/todo_model.dart';

class HomeScreen extends StatelessWidget {

  HomeScreen({super.key});

  final _controller = TextEditingController();

  void onCancelDialog(BuildContext context) {
    _controller.clear();
    Navigator.pop(context);
  }

  void onSaveTask(BuildContext context) {
    context.read<TodoCubit>().addTodo(_controller.text);
    _controller.clear();
    Navigator.pop(context);
  }

  void createNewTask(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return DialogBox(
            controller: _controller,
            onCancel: () => onCancelDialog(context),
            onSave: () => onSaveTask(context),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          title: Text(
            'Todo App',
            style: TextStyle(color: Colors.white),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blueGrey,
          onPressed: () => createNewTask(context),
          child: Icon(
            Icons.add,
            color: Colors.white,
          ),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        ),
        body: BlocBuilder<TodoCubit,List<TodoModel>>(builder: (context,todoList){
          return ListView.builder(
              itemCount: todoList.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: Key(todoList[index].taskName),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) {
                    context.read<TodoCubit>().deleteTodo(index);
                  },
                  child: TodoTile(
                      taskName: todoList[index].taskName,
                      isCompleted: todoList[index].isCompleted,
                      onChanged: (value) => context.read<TodoCubit>().updateTodo(index),
                ));
              });
        })
    );
  }
}
