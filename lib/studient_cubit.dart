import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:studient_record/studient.dart';

part 'studient_state.dart';

class StudientCubit extends Cubit<StudientState> {
  StudientCubit() : super(StudientIntialState(studient: [
    Student(id: '#6390', name: 'Reem Altarsha'),
    Student(id: '#10045', name: 'Maria Garcia'),
    Student(id: '#10088', name: 'Sam Smith'),]));



  void addStudent() {
    final newStudent = Student(
      id: '#${10000 + state.studient.length + 1}',
      name: 'New Student',
    );

    emit(StudientState(studient:[...state.studient, newStudent]));
  }

  void deleteStudent(Student student) {
    final updatedList =
    state.studient.where((s) => s != student).toList();

    emit(StudientState(studient: updatedList));
  }
}
