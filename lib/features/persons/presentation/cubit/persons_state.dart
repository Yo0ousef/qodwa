import 'package:qodwaa/features/persons/domain/entities/person.dart';

abstract class PersonsState {
  final List<Person> persons;
  const PersonsState({this.persons = const []});
}

class PersonsInitial extends PersonsState {}

class PersonsLoading extends PersonsState {
  const PersonsLoading({super.persons});
}

class PersonsLoaded extends PersonsState {
  const PersonsLoaded(List<Person> persons) : super(persons: persons);
}

class PersonsError extends PersonsState {
  final String message;
  const PersonsError(this.message, {super.persons});
}
