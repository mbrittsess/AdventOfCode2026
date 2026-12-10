with Ada.Text_IO; use Ada.Text_IO;
with Ada.Characters.Handling; use Ada.Characters.Handling;

procedure Day4 is
   type Barcode_Symbol is (r, o, y, g, b, v, '?');
   subtype Instruction is Barcode_Symbol range r .. v;

   type Input_Barcode is array(Positive range <>) of Barcode_Symbol;
   type Instruction_Code is array(Positive range <>) of Instruction;

   Input_Error : exception;
   Program_Error : exception;

   function Character_To_Symbol(C : Character) return Barcode_Symbol is
   begin
      case C is
         when 'r' => return r;
         when 'o' => return o;
         when 'y' => return y;
         when 'g' => return g;
         when 'b' => return b;
         when 'v' => return v;
         when '?' => return '?';
         when others => raise Input_Error with "Unrecognized character " & C;
      end case;
   end Character_To_Symbol;

   function Get_Barcode return Input_Barcode is
      Line : String := Get_Line;
   begin
      --Put_Line("Read the following input: " & Line);
      return (for C of Line => Character_To_Symbol(C));
   end Get_Barcode;
   -- function Get_Barcode return Input_Barcode is
   --    (for C of Get_Line => Character_To_Symbol(C));
   
   type Test_Result is (Pass, Fail, Hard_Fail);

   function Test_Complete_Code ( Trial : Instruction_Code; Input : Input_Barcode ) return Boolean is
   begin
      if Trial'Length < Input'Length then
         return Test_Complete_Code(Trial & Trial, Input);
      end if;

      for Index in Input'Range loop
         if Input(Index) /= '?' and then Trial(Index) /= Input(Index) then
            return False;
         end if;
      end loop;

      return True;
   end Test_Complete_Code;

   function Test_Code (
      Trial_Prefix : Instruction_Code;
      Trial_Length : Positive;
      Input : Input_Barcode
   ) return Boolean is
   begin
      if Trial_Prefix'Length = Trial_Length then
         if Test_Complete_Code(Trial_Prefix, Input) then
            --Put("  The following solution works: ");
            --for Symbol of Trial_Prefix loop
            --   Put(To_Lower(Symbol'Image));
            --end loop;
            --New_Line;

            return True;
         else
            return False;
         end if;
      else
         for Symbol in Instruction loop
            if Test_Code(Trial_Prefix & Symbol, Trial_Length, Input) then
               return True;
            end if;
         end loop;

         return False;
      end if;
   end Test_Code;

   function Find_Shortest_Solution ( Input : Input_Barcode ) return Positive is
   begin
      for Trial_Length in Input'Range loop
         --Put_Line("  Trying a code of length " & Trial_Length'Image);
         for First_Symbol in Instruction loop
            if Test_Code((1 => First_Symbol), Trial_Length, Input) then
               return Trial_Length;
            end if;
         end loop;
      end loop;
      raise Program_Error with "Unable to find solution";
   end Find_Shortest_Solution;

   Total_Instructions : Natural := 0;
begin
   while not End_Of_File loop
      declare
         Input : Input_Barcode := Get_Barcode;
         Shortest : Positive := Find_Shortest_Solution(Input);
      begin
         --Put_Line("  Shortest solution for it is: " & Shortest'Image);
         Total_Instructions := Total_Instructions + Shortest;
      end;
   end loop;

   Put_Line("Solution: " & Total_Instructions'Image & " instructions.");
end Day4;