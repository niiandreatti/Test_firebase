import 'package:bloc/bloc.dart';
import 'package:biro_gay_/note.dart';
import 'package:biro_gay_/rest_provider.dart';

class ManagerBloc extends Bloc<ManagerEvent, ManagerState> {
  ManagerBloc() : super(InsertState()) {
    on<SubmitEvent>((SubmitEvent event, emit) {
      RestProvider.helper.insertNote(event.note);
    });
    on<BackendEvent>((event, emit) {
      // Fazer algo
    });
  }
}

/*
 Eventos
*/
abstract class ManagerEvent {}

class SubmitEvent extends ManagerEvent {
  Note note;
  SubmitEvent({required this.note});
}

class BackendEvent extends ManagerEvent {}

/*
 Estados
*/
abstract class ManagerState {}

class InsertState extends ManagerState {}
