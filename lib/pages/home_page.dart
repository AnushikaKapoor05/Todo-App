import 'package:flutter/material.dart';
import 'package:todo/component/dialog_box.dart';
import 'package:todo/component/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller=TextEditingController();


  List todoList=[
    ['make tutorial',false,], ['do dance',false,]
  ];
  void checkBoxChanged(value ,index)
  {
    setState(() {
      todoList[index][1]=!todoList[index][1];
    });
  }
  void createNewTask()
  {
    showDialog(context: context, builder: (context){
      return DialogBox(controller:_controller ,onSave: (){}, onCancel: (){},);
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade100,
      appBar: AppBar(title: Text('Todo List'),elevation: 4,),
      floatingActionButton: FloatingActionButton(onPressed: createNewTask,
        child: Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (context,index){
          return TodoTile(taskName: todoList[index][0],
            taskCompleted: todoList[index][1],
            onChanged: (value)=>checkBoxChanged(value,index),
          );
        },
      ),

    );
  }
}