import json
import random
import string
import os


def save_user_data(user_data, directory="./user_data/"):
    """
    Manipula um dicionário para armazenar dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        directory (str): Diretório onde o arquivo será salvo (padrão: "./user_data/")
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Verifica se o diretório existe, caso contrário, cria
    if not os.path.exists(directory):
        os.makedirs(directory)
    
    # Gera um nome de arquivo aleatório
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    filepath = os.path.join(directory, f"{random_filename}.json")
    
    # Salva os dados do usuário no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    return filepath


def load_user_data(filepath):
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        filepath (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        return json.load(file)


def update_user_data(filepath, new_data):
    """
    Atualiza os dados de usuário em um arquivo existente.
    
    Args:
        filepath (str): Caminho do arquivo a ser atualizado
        new_data (dict): Novos dados a serem adicionados ou atualizados
    
    Returns:
        str: Caminho do arquivo atualizado
    """
    # Carrega os dados existentes
    try:
        with open(filepath, 'r', encoding='utf-8') as file:
            existing_data = json.load(file)
    except FileNotFoundError:
        existing_data = {}
    
    # Atualiza com os novos dados
    existing_data.update(new_data)
    
    # Salva os dados atualizados
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(existing_data, file, ensure_ascii=False, indent=4)
    
    return filepath


# Exemplo de uso
if __name__ == "__main__":
    # Exemplo de dados de usuário
    user_info = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo",
        "profissao": "Desenvolvedor"
    }
    
    # Salva os dados em um arquivo com nome aleatório
    saved_file = save_user_data(user_info)
    print(f"Dados do usuário salvos em: {saved_file}")
    
    # Carrega e exibe os dados
    loaded_data = load_user_data(saved_file)
    print("Dados carregados:")
    print(json.dumps(loaded_data, indent=2, ensure_ascii=False))
    
    # Atualiza os dados
    updated_info = {
        "idade": 31,
        "telefone": "+55 11 99999-9999"
    }
    
    update_user_data(saved_file, updated_info)
    print(f"Dados atualizados em: {saved_file}")
    
    # Carrega e exibe os dados atualizados
    updated_data = load_user_data(saved_file)
    print("Dados atualizados:")
    print(json.dumps(updated_data, indent=2, ensure_ascii=False))