// Definindo um enum de exemplo
#[derive(Debug)]
enum Status {
    Ativo,
    Inativo,
    Pendente,
    Bloqueado,
}

// Função que utiliza match para lidar com diferentes valores do enum
fn descricao_status(status: Status) -> String {
    match status {
        Status::Ativo => String::from("O usuário está ativo e pode acessar o sistema."),
        Status::Inativo => String::from("O usuário está inativo e precisa reativar sua conta."),
        Status::Pendente => String::from("O usuário está pendente e aguarda aprovação."),
        Status::Bloqueado => String::from("O usuário está bloqueado e não pode acessar o sistema."),
    }
}

fn main() {
    // Testando o match com diferentes valores do enum
    let status_atual = Status::Ativo;
    println!("Status: {:?} - {}", status_atual, descricao_status(status_atual));

    let status_atual = Status::Inativo;
    println!("Status: {:?} - {}", status_atual, descricao_status(status_atual));

    let status_atual = Status::Pendente;
    println!("Status: {:?} - {}", status_atual, descricao_status(status_atual));

    let status_atual = Status::Bloqueado;
    println!("Status: {:?} - {}", status_atual, descricao_status(status_atual));

    // Salvando exemplos em um arquivo
    use std::fs::File;
    use std::io::Write;
    
    // Criando um nome de arquivo aleatório
    let random_filename = format!("saida_{}.txt", rand::random::<u32>());
    let mut file = File::create(&random_filename).expect("Falha ao criar arquivo");
    
    writeln!(file, "{}", descricao_status(Status::Ativo)).expect("Falha ao escrever no arquivo");
    writeln!(file, "{}", descricao_status(Status::Inativo)).expect("Falha ao escrever no arquivo");
    writeln!(file, "{}", descricao_status(Status::Pendente)).expect("Falha ao escrever no arquivo");
    writeln!(file, "{}", descricao_status(Status::Bloqueado)).expect("Falha ao escrever no arquivo");
    
    println!("Saída salva no arquivo: {}", random_filename);
}

// Adicionando a dependência rand no código (necessário adicionar ao Cargo.toml em um projeto real)
use rand;