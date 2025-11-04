import json
import random
import string
import os


def save_user_data(user_data, directory="/workspace"):
    """
    Manipula um dicionário de dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        directory (str): Diretório onde o arquivo será salvo (padrão: /workspace)
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Validação para garantir que user_data é um dicionário
    if not isinstance(user_data, dict):
        raise TypeError("user_data deve ser um dicionário")
    
    # Gera um nome de arquivo aleatório
    random_filename = generate_random_filename()
    filepath = os.path.join(directory, random_filename)
    
    # Salva os dados do usuário no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    print(f"Dados do usuário salvos em: {filepath}")
    return filepath


def generate_random_filename(length=10, prefix="user_data_", suffix=".json"):
    """
    Gera um nome de arquivo aleatório.
    
    Args:
        length (int): Comprimento da parte aleatória do nome do arquivo
        prefix (str): Prefixo do nome do arquivo
        suffix (str): Sufixo do nome do arquivo (extensão)
    
    Returns:
        str: Nome de arquivo aleatório
    """
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{prefix}{random_string}{suffix}"


def load_user_data(filepath):
    """
    Carrega dados de usuário de um arquivo.
    
    Args:
        filepath (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        return json.load(file)


def update_user_data(filepath, new_data):
    """
    Atualiza dados de usuário em um arquivo existente.
    
    Args:
        filepath (str): Caminho do arquivo a ser atualizado
        new_data (dict): Novos dados a serem adicionados ou atualizados
    
    Returns:
        str: Caminho do arquivo atualizado
    """
    # Carrega os dados existentes
    try:
        with open(filepath, 'r', encoding='utf-8') as file:
            user_data = json.load(file)
    except FileNotFoundError:
        user_data = {}
    
    # Atualiza com os novos dados
    user_data.update(new_data)
    
    # Salva os dados atualizados
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    print(f"Dados do usuário atualizados em: {filepath}")
    return filepath


# Exemplo de uso
if __name__ == "__main__":
    # Exemplo de dados de usuário
    sample_user_data = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo",
        "profissao": "Desenvolvedor"
    }
    
    # Salva os dados do usuário em um arquivo com nome aleatório
    saved_file = save_user_data(sample_user_data)
    
    # Carrega e exibe os dados salvos
    loaded_data = load_user_data(saved_file)
    print("\nDados carregados do arquivo:")
    print(json.dumps(loaded_data, indent=4, ensure_ascii=False))
    
    # Atualiza os dados do usuário
    update_user_data(saved_file, {"idade": 31, "novo_campo": "valor adicionado"})
    
    # Carrega e exibe os dados atualizados
    updated_data = load_user_data(saved_file)
    print("\nDados após atualização:")
    print(json.dumps(updated_data, indent=4, ensure_ascii=False))