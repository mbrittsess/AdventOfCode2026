package Day1_Types is
   type Container_ID is range 100 .. 999;

   function To_Container_ID ( S : String ) return Container_ID;
end Day1_Types;