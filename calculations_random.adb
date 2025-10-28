package body Calculations_Random is

   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;

   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Abs_Base : Integer := Base;
   begin
      if Exponent = 0 then
         return 1;
      end if;
      
      if Base < 0 and (Exponent mod 2 = 1) then
         -- Negative base raised to odd power gives negative result
         Abs_Base := -Base;
         for I in 1..Exponent loop
            Result := Result * Abs_Base;
         end loop;
         return -Result;
      else
         for I in 1..Exponent loop
            Result := Result * Abs_Base;
         end loop;
         return Result;
      end if;
   end Power;

   function Absolute_Value(Value : Integer) return Natural is
   begin
      if Value < 0 then
         return Natural(-Value);
      else
         return Natural(Value);
      end if;
   end Absolute_Value;

   function Factorial(N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Max(A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;

   function Min(A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;

end Calculations_Random;