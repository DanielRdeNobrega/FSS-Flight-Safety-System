-----------------------------------------------------------------------
-- Display 
--
-- Tarea_Display: Prio 8, cada 1000 ms. Lee el registro de estado
-- (Status_Record) y lo visualiza en el monitor.
-----------------------------------------------------------------------
package Display is
private
   task Tarea_Display is
      pragma Priority (8);
   end Tarea_Display;
end Display;
