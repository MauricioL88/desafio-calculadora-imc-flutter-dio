class PesoInvalidoException implements Exception {
  final String? message;
  PesoInvalidoException(this.message);

  @override
  String toString() => 'Erro no Peso: $message';
}
