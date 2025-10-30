Sub ArmazenarDadosEmArrayESalvar()
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim pastaAtual As String
    Dim nomeArquivo As String
    Dim caminhoCompleto As String
    
    ' Definir a planilha ativa
    With ActiveSheet
        ' Encontrar a última linha e coluna com dados
        ultimaLinha = .Cells(.Rows.Count, 1).End(xlUp).Row
        ultimaColuna = .Cells(1, .Columns.Count).End(xlToLeft).Column
        
        ' Redimensionar o array para armazenar os dados
        ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
        
        ' Preencher o array com os dados da planilha
        For i = 1 To ultimaLinha
            For j = 1 To ultimaColuna
                dadosArray(i, j) = .Cells(i, j).Value
            Next j
        Next i
    End With
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 1000) & ".xlsx"
    pastaAtual = ThisWorkbook.Path
    caminhoCompleto = pastaAtual & "\" & nomeArquivo
    
    ' Criar novo workbook e colar os dados do array
    Dim novoWb As Workbook
    Set novoWb = Workbooks.Add
    With novoWb.Sheets(1)
        For i = 1 To UBound(dadosArray, 1)
            For j = 1 To UBound(dadosArray, 2)
                .Cells(i, j).Value = dadosArray(i, j)
            Next j
        Next i
    End With
    
    ' Salvar o novo arquivo com o nome aleatório
    novoWb.SaveAs Filename:=caminhoCompleto
    novoWb.Close SaveChanges:=False
    
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub