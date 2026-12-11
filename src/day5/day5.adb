with Ada.Text_IO; use Ada.Text_IO;
with Ada.Text_IO.Integer_IO;

procedure Day5 is
   -- Section dealing with manipulating the display and its value
   package Natural_IO is new Ada.Text_IO.Integer_IO(Natural);

   subtype Display_Value is Natural range 0 .. 999;

   Encountered : array(Display_Value'Range) of Boolean := (others => False);

   Display : String(1 .. 3) := "  0";

   procedure Set_Display( S : String(1..3) ) is
   begin
      Display := S;
   end Set_Display;

   procedure Set_Display( I : Display_Value ) is
   begin
      Natural_IO.Put(Display, I);
   end Set_Display;

   function Get_Display return String is
   begin
      return Display;
   end Get_Display;

   function Get_Display return Display_Value is
   begin
      return Display_Value'Value(Display);
   end Get_Display;

   -- Section defining the procedures for each button
   procedure Button_0_To_9 is -- [0->9]
      Old_S : String(1..3) := Get_Display;
      New_S : String(1..3) := (for C of Old => (if C = '0' then '9' else C));
   begin
      Set_Display(New_S);
   end Button_0_To_9;

   procedure Button_Oct is -- [oct]
      Old_Val : Display_Value is Get_Display;
      New_S : String(1..3);
   begin
      Natural_IO.Put(New_S, Old_Val, Base => 8);
      Set_Display(New_S);
   end Button_Oct;

   procedure Button_1_To_9 is -- [1->9]
      Old_S : String(1..3) := Get_Display;
      New_S : String(1..3) := (for C of Old => (if C = '1' then '9' else C));
   begin
      Set_Display(New_S);
   end Button_1_To_9;

   procedure Button_Times_6 is -- [*6]
      Old_Val : Display_Value := Get_Display;
      New_Val : Display_VAlue := Old_Val * 6;
   begin
      Set_Display(New_Val);
   end Button_Times_6;

   procedure Button_7 is -- [7]
      -- This numeric manipulation eliminates the need to special-case
      -- behavior for when the display value is just "  0"
      Old_Val : Display_Value := Get_Display;
      New_Val : Display_Value := (Old_Val*10) + 7;
   begin
      Set_Display(New_Val);
   end Button_7;

   procedure Button_Bksp is -- [bksp]
      -- This numeric manipulation is simpler than string manipulation
      Old_Val : Display_Value := Get_Display;
      New_Val : Display_Value := Old_Val / 10;
   begin
      Set_Display(New_Val);
   end Button_Bksp;

   procedure Button_5 is -- [5]
      -- This numeric manipulation eliminates the need to special-case
      -- behavior for when the display value is just "  0"
      Old_Val : Display_Value := Get_Display;
      New_Val : Display_Value := (Old_Val*10) + 5;
   begin
      Set_Display(New_Val);
   end Button_5;

   procedure Button_Times_9 is -- [*9]
      Old_Val : Display_Value := Get_Display;
      New_Val : Display_Value := Old_Val * 9;
   begin
      Set_Display(New_Val);
   end Button_Times_9;

   procedure Button_Divide_2 is -- [/2]
      Old_Val : Display_Value := Get_Display;
      New_Val : Display_Value := Old_Val / 2;
   begin
      Set_Display(New_Val);
   end Button_Divide_2;

   -- Array of button handlers
   type Button_Handler_Reference is not null access procedure;

   Button_Handlers : array(Positive range <>) of Button_Handler_Reference := (
      Button_0_To_9'Access,
      Button_Oct'Access,
      Button_1_To_9'Access,
      Button_Times_6'Access,
      Button_7'Access,
      Button_Bksp'Access,
      Button_5'Access,
      Button_Times_9'Access,
      Button_Divide_2'Access
   );
begin
end Day5;