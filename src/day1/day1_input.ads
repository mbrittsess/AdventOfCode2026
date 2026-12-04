with Mapped_Input;
with Day1_Types; use Day1_Types;

package Day1_Input is
   package Day1_Mapped is new Mapped_Input (
      Input_Type => Container_ID,
      To_Input   => To_Container_ID
   );

   subtype Input_Index is Day1_Mapped.Input_Index;
   subtype Input_Collection is Day1_Mapped.Input_Collection;
end Day1_Input;