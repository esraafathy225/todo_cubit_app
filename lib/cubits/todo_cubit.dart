import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/todo_model.dart';

class TodoCubit extends Cubit<List<TodoModel>>{

  final List<TodoModel> _todoList=[];

  TodoCubit() : super([]){
    loadTodos();
  }

  void loadTodos(){
    if(_todoList.isNotEmpty){
      emit(_todoList);
    }
  }

  void addTodo(String title){
    final newTask= TodoModel(taskName: title, isCompleted: false);
    _todoList.add(newTask);
    emit([...state,newTask]);
  }

  void updateTodo(int index){
    state[index].isCompleted = ! state[index].isCompleted;
    _todoList.removeAt(index);
    _todoList.insert(index, state[index]);
    emit([...state]);
  }

  void deleteTodo(int index){
    _todoList.removeAt(index);
    emit([...state]..removeAt(index));
  }
}