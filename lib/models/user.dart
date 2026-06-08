class User {
  String name;
  int age;
  List<String> proffesions;

  User({required this.name, required this.age, required this.proffesions});

  // argumentos opcionales, retorna nueva instancia del model user. Regresa nueva instancia del objeto. Copias de instancias.
  User copyWith({String? name, int? age, List<String>? proffesions}) => User(
    // Si viene el argumento, cambialo, si no, envia el anterior.
    name: name ?? this.name,
    age: age ?? this.age,
    proffesions: proffesions ?? this.proffesions,
  );
}
