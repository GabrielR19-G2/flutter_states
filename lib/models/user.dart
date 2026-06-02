class User {
  final String name;
  final int age;
  final List<String> proffesions;

  User({required this.name, required this.age, required this.proffesions});

  ///
  /// retornar nueva instancia de usuario. copiarUsuario -> copyWith.
  User copyWith({
    //argumentos opcionales
    String? name,
    int? edad,
    List<String>? profesiones,
  }) => User(
    name: name ?? this.name,
    age: age ?? this.age,
    proffesions: proffesions ?? this.proffesions,
  );
}



/**
 * Bloc -> Robusto. se puede expandir con RXdart (streams)
 * RX dart?? 
 */