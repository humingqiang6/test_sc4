-- Pacote genérico para listas em Ada
generic
    type Item_Type is private;
package Generic_List is
    type List is private;
    
    -- Cria uma nova lista vazia
    function Create return List;
    
    -- Adiciona um item à lista
    procedure Add_Item (L : in out List; Item : in Item_Type);
    
    -- Remove um item da lista
    procedure Remove_Item (L : in out List; Index : in Integer);
    
    -- Obtém um item da lista
    function Get_Item (L : in List; Index : in Integer) return Item_Type;
    
    -- Retorna o tamanho da lista
    function Length (L : in List) return Integer;
    
    -- Verifica se a lista está vazia
    function Is_Empty (L : in List) return Boolean;
    
    -- Limpa a lista
    procedure Clear (L : in out List);
    
private
    type Node;
    type Node_Ptr is access Node;
    
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Integer := 0;
    end record;
end Generic_List;