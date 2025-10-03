import 'dart:async';

import 'package:dio/dio.dart';
import 'package:biro_gay_/note.dart';
import 'package:socket_io_client/socket_io_client.dart';

class RestProvider {
  static RestProvider helper = RestProvider._();
  RestProvider._();

  Dio dio = Dio();
  String baseUrl = "https://biroapp-a68fe-default-rtdb.firebaseio.com";

  insertNote(Note note) {
    dio.post("$baseUrl/notes/.json", data: note.toMap());
  }

  deleteNote(String noteId) {
    dio.delete("$baseUrl/notes/$noteId");
  }

  updateNote(Note note) {
    dio.put("$baseUrl/notes/${note.tarefa}", data: note.toMap());
  }

  Future<Note> getNote(String noteId) async {
    Response res = await dio.get("$baseUrl/notes/$noteId");

    Map aux = res.data;
    aux["id"] = noteId;

    return Note.fromMap(aux);
  }

  Future<List<Note>> getNoteList() async {
    Response res = await dio.get("$baseUrl/notes/");

    List<Note> noteList = [];

    res.data.forEach((key, value) {
      value["tarefa"] = key;
      Note note = Note.fromMap(value);
      noteList.add(note);
    });

    return noteList;
  }

  Stream get stream {
    controller ??= StreamController();

    Socket socket = io(
      baseUrl,
      OptionBuilder().setTransports(['websocket']).build(),
    );
    socket.on("server_information", (data) {
      controller!.sink.add("invalidate");
    });
    return controller!.stream;
  }

  StreamController? controller;
}
