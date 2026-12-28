-----------------------------------------------------------------------
-- Selected_Mode (objeto protegido del modo de funcionamiento del FSS)
--
-- Almacena si el sistema opera en modo automatico (True) o manual
-- (False). Arranca en modo automatico.
-----------------------------------------------------------------------
package Selected_Mode is

   procedure conmutar_modo;
   function es_automatico return Boolean;

end Selected_Mode;