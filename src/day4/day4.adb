with Ada.Text_IO; use Ada.Text_IO;

procedure Day4 is
   type Barcode_Symbol is (r, o, y, g, b, v, '?');
   subtype Instruction is Barcode_Symbol range r .. v;

   type Input_Barcode is array(Positive range <>) of Barcode_Symbol;
   type Instruction_Code is array(Positive range <>) of Instruction;

   Input_Error : exception;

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
      (for C of Get_Line => Character_To_Symbol(C));
   
   type Test_Result is (Pass, Fail, Hard_Fail);

begin
   while not End_Of_File loop
      declare
         Input : Input_Barcode := Get_Barcode;
      begin
      end;
   end loop;
end Day4;