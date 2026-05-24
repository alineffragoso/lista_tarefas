class DBHelper {
  // Uma lista na memória do computador que finge ser o banco de dados
  static final List<Map<String, dynamic>> _bancoVirtual = [];
  static int _idContador = 1;

  // Função de INSERÇÃO (Salvar)
  Future<int> inserirTarefa(String titulo) async {
    await Future.delayed(const Duration(milliseconds: 100)); // Simula o tempo do banco
    _bancoVirtual.add({'id': _idContador, 'titulo': titulo});
    _idContador++;
    return _idContador;
  }

  // Função de LEITURA (Buscar)
  Future<List<Map<String, dynamic>>> buscarTarefas() async {
    await Future.delayed(const Duration(milliseconds: 100)); // Simula o tempo do banco
    // Retorna a lista invertida (mais recentes primeiro)
    return List.from(_bancoVirtual.reversed);
  }
}
