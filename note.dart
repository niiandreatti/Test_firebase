class Note {
  String tarefa;
  String urgencia;
  String description;

  Note(
      {required this.tarefa,
      required this.urgencia,
      required this.description});

  factory Note.fromMap(Map map) {
    return Note(
      tarefa: map["tarefa"],
      urgencia: map["urgencia"],
      description: map["description"],
    );
  }

  toMap() {
    return {"tarefa": tarefa, "urgencia": urgencia, "description": description};
  }
}
