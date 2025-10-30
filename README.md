# VBA Array Data Storage

Este projeto contém um código VBA que demonstra como armazenar dados de uma planilha em um array e salvá-los em um novo arquivo com nome aleatório.

## Arquivos incluídos:

1. `SaveSheetDataToArray.bas` - Código VBA que:
   - Lê todos os dados da planilha ativa
   - Armazena esses dados em um array bidimensional
   - Gera um nome de arquivo aleatório baseado na data/hora atual
   - Cria um novo arquivo Excel com os dados do array
   - Salva o novo arquivo com o nome aleatório gerado

2. `planilha_exemplo.xlsx` - Arquivo Excel de exemplo com dados para testar o código

3. `dados_exemplo.csv` - Arquivo CSV fonte para gerar o Excel de exemplo

## Como usar:

1. Abra o Excel e pressione `ALT + F11` para acessar o Editor do VBA
2. Insira um novo módulo (`Insert > Module`)
3. Cole o código do arquivo `SaveSheetDataToArray.bas`
4. Execute a macro `SaveSheetDataToArray`

O código irá:
- Ler os dados da planilha ativa
- Criar um novo arquivo Excel com os dados
- O nome do arquivo será gerado automaticamente com o formato: `Dados_ddmmyyyy_hhmmss_numeroaleatorio.xlsx`
- Exibir uma mensagem confirmando o nome do arquivo salvo

## Funcionalidades do código:

- Detecção automática do intervalo de dados na planilha
- Armazenamento eficiente em array bidimensional
- Geração de nome de arquivo único para evitar conflitos
- Preservação de todos os dados originais no novo arquivo