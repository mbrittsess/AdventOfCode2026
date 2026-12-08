with Ada.Text_IO; use Ada.Text_IO;
with Grid_Input;

procedure Day3 is
   Grid : constant Grid_Input.Character_Grid := Grid_Input.Get_Grid_Input;

   Max_Row : constant Positive := Grid'Length(1);
   Max_Col : constant Positive := Grid'Length(2);

   function Is_Tree_At( Row, Col : Positive ) return Boolean is
   begin
      return Grid(Row, Col) = '#';
   end Is_Tree_At;

   subtype Square_Width is Positive range 2 .. Positive'Last;

   function Is_Square_At( Row, Col : Positive; Width : Square_Width ) return Boolean is
      Ofs : Positive := Width - 1;
   begin
      return Is_Tree_At(Row,Col)
         and then Is_Tree_At(Row,Col+Ofs)
         and then Is_Tree_At(Row+Ofs,Col)
         and then Is_Tree_At(Row+Ofs,Col+Ofs);
   end Is_Square_At;

   Num_Squares : Natural := 0;
begin
   for Row in 1 .. Max_Row-1 loop
      for Col in 1 .. Max_Col-1 loop
         if Is_Tree_At(Row, Col) then -- Could this be the top-left of a square?
            for Ofs in 1 .. Positive'Min(Max_Row-Row, Max_Col-Col) loop
               if Is_Square_At(Row, Col, Ofs+1) then
                  Num_Squares := @ + 1;
               end if;
            end loop;
         end if;
      end loop;
   end loop;

   Put_Line("Found " & Num_Squares'Image & " squares.");
end Day3;