with Ada.Text_IO; use Ada.Text_IO;
with Ada.IO_Exceptions;

procedure Day2 is
   type Waypoint is (Red, Orange, Yellow, Green, Blue, Violet);

   Distances : array(Waypoint, Waypoint) of Positive := (
      --             Red Orange Yellow  Green   Blue Violet
      Red    => (      6,     5,     4,     3,     2,     1 ),
      Orange => (      1,     6,     5,     4,     3,     2 ),
      Yellow => (      2,     1,     6,     5,     4,     3 ),
      Green  => (      3,     2,     1,     6,     5,     4 ),
      Blue   => (      4,     3,     2,     1,     6,     5 ),
      Violet => (      5,     4,     3,     2,     1,     6 )
   );

   Input_Line : String := Get_Line;
   Current_Location : Waypoint := Red;
   Current_Distance : Natural := 0;

   Next_Location : Waypoint;
begin
   for C : Character of Input_Line loop
      Next_Location := (case C is
         when 'r' => Red,
         when 'o' => Orange,
         when 'y' => Yellow,
         when 'g' => Green,
         when 'b' => Blue,
         when 'v' => Violet,

         when others => raise Ada.IO_Exceptions.Data_Error with ("Unknown input character: " & C));
      Current_Distance := Current_Distance + Distances(Next_Location, Current_Location);
      Current_Location := Next_Location;
   end loop;
   Put_Line("Final tally is: " & Current_Distance'Image);
end Day2;