# Armazenar Dados em Array VBA e Salvar em Arquivo com Nome Aleatório

Este projeto contém uma solução em VBA (Visual Basic for Applications) que demonstra como:

1. Armazenar dados de uma planilha em um array
2. Salvar esses dados em um novo arquivo Excel com um nome aleatório

## Arquivos do Projeto

- `ArmazenarDadosArray.bas`: Código VBA com a macro que executa a funcionalidade
- `PlanilhaTeste.xlsx`: Arquivo de exemplo criado para testar a funcionalidade

## Como Usar

1. Abra o Excel e pressione `ALT + F11` para acessar o Editor VBA
2. No Editor VBA, vá para `Inserir > Módulo`
3. Cole o conteúdo do arquivo `ArmazenarDadosArray.bas` no módulo
4. Abra a planilha que contém os dados que deseja processar
5. Execute a macro `ArmazenarDadosEmArrayESalvar()`

## Funcionalidades do Código

- Lê todos os dados da planilha ativa
- Armazena os dados em um array bidimensional
- Gera um nome de arquivo aleatório no formato: `Dados_ddmmyyyy_hhmmss_numero.xlsx`
- Cria um novo arquivo Excel com os dados do array
- Salva o novo arquivo na mesma pasta do arquivo original

## Observações

- O nome do arquivo gerado inclui data, hora e um número aleatório para garantir unicidade
- O código identifica automaticamente o intervalo de dados na planilha ativa
- O novo arquivo será salvo no mesmo diretório do arquivo original

## Exemplo de Nome de Arquivo Gerado

`Dados_31102025_143022_456.xlsx`

Onde:
- `31102025` é a data (dia/mês/ano)
- `143022` é a hora (hora/minuto/segundo)
- `456` é um número aleatório