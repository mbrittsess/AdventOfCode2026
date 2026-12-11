with Ada.Text_IO; use Ada.Text_IO;

procedure Day5 is
   -- Section dealing with manipulating the display and its value
   package Natural_IO is new Ada.Text_IO.Integer_IO(Natural);

   subtype Display_Value is Natural range 0 .. 999;

   Encountered : array(Display_Value'Range) of Boolean := (others => False);
   Sum_Encountered : Natural := 0;

   -- Section defining the procedures for each button
   function Button_0_To_9(V : Display_Value) return Display_Value is -- [0->9]
      S : String(1..3);
   begin
      Natural_IO.Put(S, V);
      for I in S'Range loop
         if S(I) = '0' then
            S(I) := '9';
         end if;
      end loop;

      return Display_Value'Value(S);
   end Button_0_To_9;

   function Button_Oct(V : Display_Value) return Display_Value is -- [oct]
      OctV : Display_Value := V;
      DecV : Display_Value := 0;
      DecMul : Natural := 1;
   begin
      while OctV > 0 loop
         DecV := DecV + ((OctV rem 8) * DecMul);
         OctV := OctV / 8;
         DecMul := DecMul * 10;
      end loop;
      return DecV;
   end Button_Oct;

   function Button_1_To_9(V : Display_Value) return Display_Value is -- [1->9]
      S : String(1..3);
   begin
      Natural_IO.Put(S, V);
      for I in S'Range loop
         if S(I) = '1' then
            S(I) := '9';
         end if;
      end loop;

      return Display_Value'Value(S);
   end Button_1_To_9;

   function Button_Times_6(V : Display_Value) return Display_Value is -- [*6]
   begin
      return V * 6;
   end Button_Times_6;

   function Button_7(V : Display_Value) return Display_Value is -- [7]
      -- This numeric manipulation eliminates the need to special-case
      -- behavior for when the display value is just "  0"
   begin
      return (V * 10) + 7;
   end Button_7;

   function Button_Bksp(V : Display_Value) return Display_Value is -- [bksp]
      -- This numeric manipulation is simpler than string manipulation
   begin
      return V / 10;
   end Button_Bksp;

   function Button_5(V : Display_Value) return Display_Value is -- [5]
      -- This numeric manipulation eliminates the need to special-case
      -- behavior for when the display value is just "  0"
   begin
      return (V * 10) + 5;
   end Button_5;

   function Button_Times_9(V : Display_Value) return Display_Value is -- [*9]
   begin
      return V * 9;
   end Button_Times_9;

   function Button_Divide_2(V : Display_Value) return Display_Value is -- [/2]
   begin
      return V / 2;
   end Button_Divide_2;

   -- Array of button handlers
   type Button_Handler_Reference is not null access function ( V : Display_Value ) return Display_Value;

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

   -- Recursive trial function
   procedure Press_Buttons ( V : Display_Value; Buttons_Pressed : Natural ) is
   begin
      if not Encountered(V) then
         Sum_Encountered := Sum_Encountered + V;
         Encountered(V) := True;
      end if;

      if Buttons_Pressed < 3 then
         for Handler of Button_Handlers loop
            Press_Buttons(Handler.all(V), Buttons_Pressed+1);
         end loop;
      end if;
   end Press_Buttons;
begin
   Press_Buttons(0, 0);
   Put_Line("Sum: " & Sum_Encountered'Image);
end Day5;