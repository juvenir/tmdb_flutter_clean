class ActorEntity {
  final int id;
  final String name;
  final String? character;
  final String? profilePath;

  ActorEntity({
    required this.id,
    required this.name,
    this.character,
    this.profilePath,
  });
}
