class AlturaInvalidaExcepition implements Exception {
  final String? message;
  AlturaInvalidaExcepition(this.message);

  @override
  String toString() => 'Erro na altura: $message';
}
