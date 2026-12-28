with Ada.Interrupts.Names;
with Ada.Synchronous_Task_Control; use Ada.Synchronous_Task_Control;
with Button_Interrupt;

package body Interrupt_Handler is

   Senal : Suspension_Object;

   protected Handler is
      pragma Interrupt_Priority (Button_Interrupt.Priority_Of_External_Interrupts_2);
   private
      procedure manejador_boton;
      pragma Attach_Handler (manejador_boton,
                             Ada.Interrupts.Names.External_Interrupt_2);
   end Handler;

   protected body Handler is
      procedure manejador_boton is
      begin
         Set_True (Senal);
      end manejador_boton;
   end Handler;

   procedure esperar_pulsacion is
   begin
      Suspend_Until_True (Senal);
   end esperar_pulsacion;

end Interrupt_Handler;