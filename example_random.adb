-- Exemplo de uso do pacote genérico de listas com nome aleatório
with Ada.Text_IO; use Ada.Text_IO;
with Hlekjdkaie;

procedure Example_Random is
    package Integer_List is new Hlekjdkaie (Integer);
    use Integer_List;
    
    My_List : List;
begin
    -- Criar uma nova lista
    My_List := Create;
    
    -- Verificar se a lista está vazia
    Put_Line ("Lista vazia? " & Boolean'Image(Is_Empty(My_List)));
    
    -- Adicionar alguns elementos
    Add_Item (My_List, 10);
    Add_Item (My_List, 20);
    Add_Item (My_List, 30);
    
    Put_Line ("Tamanho da lista: " & Integer'Image(Length(My_List)));
    
    -- Obter e exibir elementos
    for I in 0 .. Length(My_List)-1 loop
        Put_Line ("Elemento na posição " & Integer'Image(I) & ": " & 
                  Integer'Image(Get_Item(My_List, I)));
    end loop;
    
    -- Remover um elemento
    Remove_Item (My_List, 1); -- Remove o elemento na posição 1 (20)
    
    Put_Line ("Após remover elemento na posição 1:");
    Put_Line ("Tamanho da lista: " & Integer'Image(Length(My_List)));
    
    for I in 0 .. Length(My_List)-1 loop
        Put_Line ("Elemento na posição " & Integer'Image(I) & ": " & 
                  Integer'Image(Get_Item(My_List, I)));
    end loop;
    
    -- Limpar a lista
    Clear (My_List);
    Put_Line ("Após limpar a lista, está vazia? " & Boolean'Image(Is_Empty(My_List)));
end Example_Random;