-- Version Raspberry: no hay External_Interrupt_2. La tarea Mode consulta
-- el pulsador cada 50 ms y despierta al detectar el flanco de subida.
with Ada.Real_Time; use Ada.Real_Time;
with devicesFSS_V1; use devicesFSS_V1;

package body Interrupt_Handler is

   procedure esperar_pulsacion is
      Anterior, Actual : PilotButton_Samples_Type;
      Siguiente : Time := Clock;
   begin
      Anterior := Read_PilotButton;
      loop
         Siguiente := Siguiente + Milliseconds (50);
         delay until Siguiente;
         Actual := Read_PilotButton;
         exit when Actual = 1 and Anterior = 0;
         Anterior := Actual;
      end loop;
   end esperar_pulsacion;

end Interrupt_Handler;
