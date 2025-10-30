from openpyxl import Workbook

# Criar um novo workbook
wb = Workbook()
ws = wb.active

# Adicionar alguns dados de exemplo
dados_exemplo = [
    ["Nome", "Idade", "Cidade", "Profissão"],
    ["João Silva", 30, "São Paulo", "Engenheiro"],
    ["Maria Oliveira", 25, "Rio de Janeiro", "Designer"],
    ["Pedro Santos", 35, "Belo Horizonte", "Professor"],
    ["Ana Costa", 28, "Salvador", "Médica"],
    ["Carlos Pereira", 42, "Curitiba", "Advogado"]
]

# Preencher a planilha com os dados de exemplo
for i, linha in enumerate(dados_exemplo, start=1):
    for j, valor in enumerate(linha, start=1):
        ws.cell(row=i, column=j, value=valor)

# Salvar a planilha
wb.save("PlanilhaTeste.xlsx")
print("Planilha de teste criada com sucesso: PlanilhaTeste.xlsx")