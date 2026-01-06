part of 'studient_cubit.dart';

@immutable
 class StudientState {
  final List<Student> studient;

  StudientState({required this.studient});
}
class StudientIntialState extends StudientState{
  StudientIntialState({required super.studient});
}
