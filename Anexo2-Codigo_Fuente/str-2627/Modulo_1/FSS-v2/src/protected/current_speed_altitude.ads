-----------------------------------------------------------------------
-- Current_Speed_Altitude  (objeto protegido "Current Speed, Altitude")
--
-- Encapsula el acceso a la velocidad y la altitud de la aeronave.
-----------------------------------------------------------------------
with devicesFSS_V1; use devicesFSS_V1;

package Current_Speed_Altitude is

   procedure leer_speed (Speed : out Speed_Samples_Type);
   procedure escribir_speed (Speed : in Speed_Samples_Type);
   procedure leer_altitude (Altitude : out Altitude_Samples_Type);

end Current_Speed_Altitude;
