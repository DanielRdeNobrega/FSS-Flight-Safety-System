with Interfaces.C; use Interfaces.C;
with System;

package body Kernel.Serial_Output is

   function C_Write (Fd : int; Buf : System.Address; N : size_t) return long;
   pragma Import (C, C_Write, "write");

   procedure Put (S : String) is
      R : long;
   begin
      if S'Length > 0 then
         R := C_Write (1, S'Address, S'Length);
      end if;
   end Put;

   procedure Put_Line (S : String) is
   begin
      Put (S & ASCII.LF);
   end Put_Line;

end Kernel.Serial_Output;
