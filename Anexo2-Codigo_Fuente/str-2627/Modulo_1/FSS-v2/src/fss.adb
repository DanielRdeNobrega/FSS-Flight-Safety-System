-----------------------------------------------------------------------
-- GRUPO 11 DE MAÑANA
--
-- FERNANDEZ RUIZ MIGUEL
-- FERNANDEZ SOTO MANUEL
-- RODRIGUEZ DE NOBREGA DANIEL
-- SANZ NIETO SERGIO
--
-- TAREAS (src/tasks/):
-- 1. Collision         : Tarea_Collision        Prio 12, cada  250 ms
-- 2. Position_Altitude : Tarea_Altitud_Joystick Prio 11, cada  200 ms
-- 3. Speed             : Tarea_Velocidad        Prio 10, cada  300 ms
-- 4. Mode              : Tarea_Modo             Prio  9, esporadica
-- 5. Display           : Tarea_Display          Prio  8, cada 1000 ms
--
-- OBJETOS PROTEGIDOS (src/protected/):
-- 1. Pitch_Roll_Command    : actuadores y estado Pitch/Roll, y arbitraje
--                            del alabeo (+45 deg) durante la maniobra de desvio.
-- 2. Current_Speed_Altitude: lectura y actualizacion protegida de velocidad
--                            y altitud de la aeronave.
-- 3. Selected_Mode         : gestion y consulta del modo de operacion
--                            (Automatico / Manual).
-- 4. Status_Record         : registro centralizado del estado del vuelo y
--                            avisos para la tarea Display.
-- 5. Interrupt_Handler     : manejador de interrupcion externa 2 (boton de
--                            modo) para sincronizacion con Tarea_Modo.
-----------------------------------------------------------------------

with Mode;
with Collision;
with Speed;
with Position_Altitude;
with Display;
pragma Unreferenced (Mode, Collision, Speed, Position_Altitude, Display);

with Kernel.Serial_Output; use Kernel.Serial_Output;
with Tools; use Tools;
with devicesFSS_V1; use devicesFSS_V1;

-- NO ACTIVAR ESTE PAQUETE MIENTRAS NO SE TENGA PROGRAMADA LA INTERRUPCION
-- Packages needed to generate button interrupts
with Ada.Interrupts.Names;
with Button_Interrupt; use Button_Interrupt;

package body fss is

    ----------------------------------------------------------------------
    ------------- procedure exported
    ----------------------------------------------------------------------
    procedure Background is
    begin
      loop
        null;
      end loop;
    end Background;
    ----------------------------------------------------------------------

begin
   Start_Activity ("Programa Principal");
   Finish_Activity ("Programa Principal");
end fss;
