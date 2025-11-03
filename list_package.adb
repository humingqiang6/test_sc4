-- Corpo do pacote genérico para listas em Ada
with Ada.Unchecked_Deallocation;

package body Generic_List is
    
    function Create return List is
        L : List;
    begin
        return L;
    end Create;
    
    procedure Add_Item (L : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => L.Head);
    begin
        L.Head := New_Node;
        L.Size := L.Size + 1;
    end Add_Item;
    
    procedure Remove_Item (L : in out List; Index : in Integer) is
        Current : Node_Ptr;
        Prev    : Node_Ptr;
        Counter : Integer := 0;
        
        procedure Free is new Ada.Unchecked_Deallocation (Node, Node_Ptr);
    begin
        if Index < 0 or Index >= L.Size then
            raise Constraint_Error with "Índice fora dos limites";
        end if;
        
        if Index = 0 then
            -- Remover o primeiro elemento
            Current := L.Head;
            L.Head := L.Head.Next;
            Free (Current);
            L.Size := L.Size - 1;
            return;
        end if;
        
        -- Encontrar o nó anterior ao que será removido
        Current := L.Head;
        for I in 1 .. Index loop
            Prev := Current;
            Current := Current.Next;
        end loop;
        
        Prev.Next := Current.Next;
        Free (Current);
        L.Size := L.Size - 1;
    end Remove_Item;
    
    function Get_Item (L : in List; Index : in Integer) return Item_Type is
        Current : Node_Ptr := L.Head;
        Counter : Integer := 0;
    begin
        if Index < 0 or Index >= L.Size then
            raise Constraint_Error with "Índice fora dos limites";
        end if;
        
        for I in 0 .. Index-1 loop
            Current := Current.Next;
        end loop;
        
        return Current.Data;
    end Get_Item;
    
    function Length (L : in List) return Integer is
    begin
        return L.Size;
    end Length;
    
    function Is_Empty (L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;
    
    procedure Clear (L : in out List) is
        Current : Node_Ptr := L.Head;
        Next    : Node_Ptr;
        
        procedure Free is new Ada.Unchecked_Deallocation (Node, Node_Ptr);
    begin
        while Current /= null loop
            Next := Current.Next;
            Free (Current);
            Current := Next;
        end loop;
        
        L.Head := null;
        L.Size := 0;
    end Clear;
    
end Generic_List;