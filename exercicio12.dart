Map<String, String> cache = {};

Future<String?> buscarDaAPI(String chave) async {
  await Future.delayed(Duration(seconds: 1));
  return chave == 'config' ? 'v1.0' : null;
}

Future<String?> buscarConfiguracao(String chave) async {
  return cache[chave] ?? await buscarDaAPI(chave);
}

void main() async {
  String? config = await buscarConfiguracao('config');
  print(config?.toUpperCase() ?? 'Configuração não encontrada');
}