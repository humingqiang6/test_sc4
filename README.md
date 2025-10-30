# Código VBA para Armazenar Dados em Array e Salvar em Arquivo com Nome Aleatório

O arquivo `VBA_Array_Save.bas` contém um código VBA que demonstra como:

1. Ler dados de uma planilha Excel para um array
2. Gerar um nome aleatório para um arquivo
3. Salvar os dados do array em um arquivo de texto

## Funções incluídas:

- `ArmazenarDadosEmArrayESalvar()`: Lê os dados da planilha ativa para um array e salva em um arquivo com nome aleatório
- `ExemploPreencherPlanilha()`: Preenche a planilha com dados de exemplo para testar a funcionalidade

## Como usar:

1. Importe o módulo VBA para o Excel
2. Execute a sub `ExemploPreencherPlanilha()` para criar dados de exemplo
3. Execute a sub `ArmazenarDadosEmArrayESalvar()` para salvar os dados em um arquivo com nome aleatório

O nome do arquivo gerado terá o formato: `Dados_yyyymmdd_hhmmss_numeroaleatorio.txt`