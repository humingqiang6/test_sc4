// Definição de um serviço Thrift com métodos de RPC
namespace py rpc_service
namespace java rpc_service
namespace cpp rpc_service

// Definição de exceção personalizada
exception InvalidOperation {
  1: i32 error_code,
  2: string error_msg
}

// Estrutura de exemplo
struct Data {
  1: i32 id,
  2: string name,
  3: bool active = true
}

// Serviço com métodos de RPC
service RpcService {
  // Método simples que retorna uma string
  string ping(),
  
  // Método que recebe e retorna dados
  i32 add(1:i32 num1, 2:i32 num2),
  
  // Método que trabalha com estruturas
  Data get_data(1:i32 id) throws (1:InvalidOperation io),
  
  // Método que atualiza dados
  bool update_data(1:Data data) throws (1:InvalidOperation io),
  
  // Método que retorna uma lista
  list<string> get_list(1:i32 size),
  
  // Método que recebe e manipula uma lista
  list<Data> process_data_list(1:list<Data> data_list) throws (1:InvalidOperation io)
}