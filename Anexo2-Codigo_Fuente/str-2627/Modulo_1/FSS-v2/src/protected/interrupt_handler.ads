-----------------------------------------------------------------------
-- Interrupt_Handler (objeto protegido con la RTI del boton de modo)
--
-- Captura la interrupcion del boton y desbloquea a la tarea esporadica
-- Mode mediante la entrada esperar_pulsacion.
-----------------------------------------------------------------------
package Interrupt_Handler is

   -- Bloquea a la tarea llamante hasta que salta la interrupcion del boton
   procedure esperar_pulsacion;

end Interrupt_Handler;