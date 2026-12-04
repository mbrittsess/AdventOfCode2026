with Ada.Text_IO; use Ada.Text_IO;
with Ada.Containers.Generic_Array_Sort;

with Day1_Types; use Day1_Types;

procedure Day1 is
   type Container_Info is
      record
         Id          : Container_ID;
         Occurrences : Natural;
      end record;

   type Container_Info_List is array ( Positive range <> ) of Container_Info;

   function Get_Container_Id return Container_ID is
      Line : String := Get_Line;
   begin
      return To_Container_ID(Line);
   end Get_Container_Id;

   function Get_Day_Input ( List : Container_Info_List ) return Container_Info_List is
   begin
      if End_Of_File then
         return List;
      else
         declare
            Id : Container_ID := Get_Container_Id;
            Candidate : Container_Info_List := List;

         begin
            for Idx in Candidate'Range loop
               if Id = Candidate(Idx).Id then
                  Candidate(Idx).Occurrences := Candidate(Idx).Occurrences + 1;
                  return Get_Day_Input(Candidate);
               end if;
            end loop;

            return Get_Day_Input(Candidate & Container_Info'(Id => Id, Occurrences => 1));
         end;
      end if;
   end Get_Day_Input;

   function Get_Day_Input return Container_Info_List is
      Start_List : Container_Info_List := ( 1 => ( Id => Get_Container_Id, Occurrences => 1) );
   begin
      return Get_Day_Input(Start_List);
   end Get_Day_Input;

   Containers_List : Container_Info_List := Get_Day_Input;

   function Container_Occurrence_Order ( Left, Right : Container_Info ) return Boolean is
   begin
      if Left.Occurrences = Right.Occurrences then
         return Left.Id < Right.Id;
      else
         return Left.Occurrences < Right.Occurrences;
      end if;
   end Container_Occurrence_Order;

   procedure Sort_Containers_List is new Ada.Containers.Generic_Array_Sort(
      Index_Type => Positive,
      Element_Type => Container_Info,
      Array_Type => Container_Info_List,
      "<" => Container_Occurrence_Order
   );

begin
   Sort_Containers_List(Containers_List);
   -- for Info of Containers_List loop
   --    Put_Line("ID " & Info.Id'Image & " with occurrences " & Info.Occurrences'Image);
   -- end loop;

   declare
      Lowest  : array ( Natural range <> ) of Natural := (for Idx in 1 .. 3 => Positive(Containers_List(Idx).Id));
      Highest : array ( Natural range <> ) of Natural := (for Idx in Containers_List'Last-2 .. Containers_List'Last => Positive(Containers_List(Idx).Id));

      Lowest_Mul  : Natural := Lowest'Reduce("*", 1);
      Highest_Mul : Natural := Highest'Reduce("*", 1);
   begin
      Put_Line("Highest IDs are:");
      for Id of Highest loop
         Put_Line(Id'Image);
      end loop;
      Put_Line("They multiply together as: " & Highest_Mul'Image);
      Put_Line("Lowest IDs are:");
      for Id of Lowest loop
         Put_Line(Id'Image);
      end loop;
      Put_Line("They multiply together as: " & Lowest_Mul'Image);
   end;
end Day1;