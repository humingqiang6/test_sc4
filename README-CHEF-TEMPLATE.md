# Exemplo de Template no Chef

Este diretório contém um exemplo de como usar templates no Chef para gerar arquivos de configuração e salvá-los com nomes aleatórios.

## Estrutura do Projeto

```
/workspace/chef-repo/
├── templates/
│   └── config.erb  # Template ERB para geração de arquivos de configuração
├── cookbooks/
│   └── my_cookbook/
│       └── recipes/
│           └── default.rb  # Receita Chef que usa o template
└── .chef/
    └── knife.rb  # Configuração do knife
```

## Descrição dos Arquivos

### Template (config.erb)
O arquivo `config.erb` é um template ERB (Embedded Ruby) que contém variáveis que serão substituídas dinamicamente durante a geração do arquivo de configuração.

### Receita (default.rb)
A receita `default.rb` define como o template deve ser usado, incluindo:
- Definição de variáveis para o template
- Geração de um nome de arquivo aleatório
- Criação do arquivo de configuração usando o template

## Demonstração

O script `chef-template-demo.rb` simula o funcionamento do template do Chef, mostrando como um arquivo de configuração é gerado com base nas variáveis fornecidas e salvo com um nome aleatório.

Quando executado, o script:
1. Lê o template ERB
2. Define as variáveis para preencher o template
3. Gera o conteúdo do arquivo de configuração
4. Cria um nome aleatório para o arquivo
5. Salva o arquivo com o nome aleatório

O resultado é um arquivo de configuração com um nome único (ex: `/tmp/config_20729a6ea448dee5.conf`) contendo as configurações preenchidas com base no template.