package body Day1_Types is
   function To_Container_ID ( S : String ) return Container_ID is
   begin
      return Container_ID'Value(S);
   end To_Container_ID;
end Day1_Types;