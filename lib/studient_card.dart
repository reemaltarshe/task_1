import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:studient_record/studient.dart';
import 'package:studient_record/studient.dart';
import 'package:studient_record/studient_cubit.dart';

class StudientCard extends StatelessWidget {
  const StudientCard({super.key, required this.studient});

  final Student studient;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
        key: ValueKey(studient.id),
        direction: DismissDirection.endToStart,
        onDismissed: (_){
          context.read<StudientCubit>().deleteStudent(studient);
        },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12)
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Container(
       margin: const EdgeInsets.only(bottom: 12),
       padding: const EdgeInsets.all(12),
       decoration: BoxDecoration(
       color: Colors.white,
       borderRadius: BorderRadius.circular(12),
      ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              child: Text(studient.name[0]),
            ),
          const SizedBox(width: 12),

            Expanded(
                child: Column(
                  crossAxisAlignment:  CrossAxisAlignment.start,
                  children: [
                    Text(studient.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,fontSize: 20),
                    ),
                    Text("ID : ${studient.id}",
                        style: const TextStyle(
                        fontSize: 17))
                  ],
                )
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
    ),
    );
  }
}
