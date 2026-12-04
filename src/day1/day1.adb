with Ada.Text_IO; use Ada.Text_IO;
with Ada.Containers.Generic_Array_Sort;

with Day1_Input; use Day1_Input;
with Day1_Types; use Day1_Types;

procedure Day1 is
   subtype Container_ID_Collection is Input_Collection;

   procedure Increment ( N : in out Natural ) is
   begin
      N := N + 1;
   end Increment;

   Input : constant Input_Collection := Day1_Mapped.Inputs;
   Occurrences : array ( Container_ID'Range ) of Natural := (others => 0);

   function SortByOccurrence ( Left, Right : Container_ID ) return Boolean is
      LeftOccur  : Natural := Occurrences(Left);
      RightOccur : Natural := Occurrences(Right);
   begin
      if LeftOccur = RightOccur then
         return Left < Right;
      else
         return LeftOccur < RightOccur;
      end if;
   end SortByOccurrence;

   procedure Sort_By_Occurrences is new Ada.Containers.Generic_Array_Sort(
      Index_Type   => Input_Index,
      Element_Type => Container_ID,
      Array_Type   => Input_Collection,
      "<"          => SortByOccurrence
   );

   -- Will be sorted after reading input
   IDs_By_Occurrence : Input_Collection := [for Idx in Input_Index(Container_ID'First) .. Input_Index(Container_ID'Last) => Container_ID(Idx)];
begin
   for ID : Container_ID of Input loop
      Increment(Occurrences(ID));
   end loop;

   for ID in Container_ID'Range loop
      if Occurrences(ID) /= 0 then
         Put_Line("Occurrence of ID " & ID'Image & " is " & Occurrences(ID)'Image & " times");
      end if;
   end loop;

   Sort_By_Occurrences(IDs_By_Occurrence);

   declare
      Highest1    : Container_ID := IDs_By_Occurrence(IDs_By_Occurrence'Last);
      Highest1Val : Natural      := Occurrences(Highest1);
      Highest2    : Container_ID := IDs_By_Occurrence(Input_Index'Pred(IDs_By_Occurrence'Last));
      Highest2Val : Natural      := Occurrences(Highest2);
      Highest3    : Container_ID := IDs_By_Occurrence(Input_Index'Pred(Input_Index'Pred(IDs_By_Occurrence'Last)));
      Highest3Val : Natural      := Occurrences(Highest3);

      Result : Natural := Natural(Highest1) * Natural(Highest2) * Natural(Highest3);
   begin
      Put_Line("Highest IDs are " & Highest1'Image & ", " & Highest2'Image & ", " & Highest3'Image & ".");
      Put_Line("Multiplying them together produces: " & Result'Image);
   end;
end Day1;