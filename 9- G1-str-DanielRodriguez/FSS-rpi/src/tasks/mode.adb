with Tools; use Tools;
with Interrupt_Handler;
with Selected_Mode;

package body Mode is

   task body Tarea_Modo is
   begin
      loop
         -- Se bloquea hasta que salta la RTI del boton
         Interrupt_Handler.esperar_pulsacion;
         Start_Activity ("Tarea_Modo");
         Selected_Mode.conmutar_modo;
         Finish_Activity ("Tarea_Modo");
      end loop;
   end Tarea_Modo;

end Mode;