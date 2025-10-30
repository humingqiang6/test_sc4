Sub SaveSheetDataToArray()
    Dim dados As Variant
    Dim linha As Long, coluna As Long
    Dim ultLinha As Long, ultColuna As Long
    Dim i As Long, j As Long
    Dim novoNomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Obter os dados da planilha ativa
    With ActiveSheet
        ultLinha = .Cells(.Rows.Count, 1).End(xlUp).Row
        ultColuna = .Cells(1, .Columns.Count).End(xlToLeft).Column
        
        ' Carregar dados em array
        If ultLinha > 1 Or ultColuna > 1 Then
            ReDim dados(1 To ultLinha, 1 To ultColuna)
            
            For i = 1 To ultLinha
                For j = 1 To ultColuna
                    dados(i, j) = .Cells(i, j).Value
                Next j
            Next i
        Else
            ' Se apenas uma célula contiver dados
            ReDim dados(1 To 1, 1 To 1)
            dados(1, 1) = .Cells(1, 1).Value
        End If
    End With
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    novoNomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".xlsx"
    caminhoArquivo = ThisWorkbook.Path & "\" & novoNomeArquivo
    
    ' Criar novo workbook e colar os dados
    Dim novoWB As Workbook
    Set novoWB = Workbooks.Add
    With novoWB.Sheets(1)
        For i = 1 To UBound(dados, 1)
            For j = 1 To UBound(dados, 2)
                .Cells(i, j).Value = dados(i, j)
            Next j
        Next i
    End With
    
    ' Salvar o novo arquivo
    novoWB.SaveAs Filename:=caminhoArquivo
    novoWB.Close SaveChanges:=False
    
    MsgBox "Dados salvos com sucesso no arquivo: " & novoNomeArquivo
End Sub