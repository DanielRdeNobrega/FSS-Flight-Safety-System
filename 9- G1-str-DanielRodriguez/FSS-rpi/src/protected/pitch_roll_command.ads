-----------------------------------------------------------------------
-- Pitch_Roll_Command  (objeto protegido "Pitch,Roll Command" del diagrama)
--
-- Encapsula el acceso a la escritura/lectura de actuadores y sensores
-- Pitch/Roll. Arbitra el alabeo: el del joystick se ignora mientras dura
-- la maniobra de desvio.
-----------------------------------------------------------------------
with devicesFSS_V1; use devicesFSS_V1;

package Pitch_Roll_Command is

   procedure leer_pitch_roll (Pitch : out Pitch_Samples_Type; Roll : out Roll_Samples_Type);
   procedure escribir_pitch (Pitch : in Pitch_Samples_Type);

   -- Alabeo pedido por el joystick: se ignora si hay maniobra de desvio activa
   procedure escribir_roll (Roll : in Roll_Samples_Type);

   -- Maniobra de desvio: True = alabeo 45 a la derecha, False = estabiliza a 0
   procedure maniobra_desvio (Activa : in Boolean);

end Pitch_Roll_Command;
