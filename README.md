# Manipulador de Dados de Usuário

Este projeto contém uma função Python que manipula um dicionário para armazenar dados de usuário e salva em um arquivo com nome aleatório.

## Funcionalidades

- `save_user_data(user_data, directory)`: Salva dados de usuário em um arquivo com nome aleatório
- `load_user_data(filepath)`: Carrega dados de usuário de um arquivo
- `update_user_data(filepath, new_data)`: Atualiza dados de usuário em um arquivo existente

## Características

- Geração de nomes de arquivo aleatórios (ex: `user_data_Jq5LiT4a01.json`)
- Validação de tipo para garantir que os dados são um dicionário
- Suporte a atualização de dados existentes
- Codificação UTF-8 para suportar caracteres especiais
- Formato JSON para persistência dos dados

## Exemplo de uso

```python
sample_user_data = {
    "nome": "João Silva",
    "idade": 30,
    "email": "joao.silva@example.com",
    "cidade": "São Paulo",
    "profissao": "Desenvolvedor"
}

# Salva os dados do usuário em um arquivo com nome aleatório
saved_file = save_user_data(sample_user_data)
```