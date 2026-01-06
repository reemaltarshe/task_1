import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:studient_record/studient_card.dart';
import 'package:studient_record/studient_cubit.dart';

class StudientScreen extends StatefulWidget {
  const StudientScreen({super.key});

  @override
  State<StudientScreen> createState() => _StudientScreenState();
}

class _StudientScreenState extends State<StudientScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7F9),
      appBar: AppBar(
        title: const Text('Class 10-A Students', style: TextStyle(fontWeight:FontWeight.bold),),
        centerTitle: true,
        leading: const BackButton(),
        actions: [
          IconButton(onPressed: (){}, icon: const Icon(Icons.close))
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            context.read<StudientCubit>().addStudent();},
            child: const Icon(Icons.add),),
      body: BlocBuilder<StudientCubit, StudientState>(
        builder: (context, state) {
          if (state.studient.isEmpty){
            return const Center(
              child: Text("NO studient in session", style: TextStyle(fontWeight:FontWeight.bold,fontSize: 24),),
            );
          }
          return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.studient.length,
              itemBuilder:(context,index) {
                final student = state.studient[index];
                return StudientCard(studient: student);
              }
          );
        },
      ),


          );

  }
}
