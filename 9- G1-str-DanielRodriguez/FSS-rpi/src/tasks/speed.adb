with Kernel.Serial_Output; use Kernel.Serial_Output;
with Ada.Real_Time; use Ada.Real_Time;

with Tools; use Tools;
with devicesFSS_V1; use devicesFSS_V1;

with Pitch_Roll_Command;
with Current_Speed_Altitude;
with Status_Record;
with Selected_Mode;

package body Speed is

    task body Tarea_Velocidad is

        Current_Pw: Power_Samples_Type := 0;
        Current_S: Speed_Samples_Type := 500;
        Calculated_S: Speed_Samples_type := 0;

        Current_pitch : Pitch_Samples_Type := 0;
        Current_roll : Roll_Samples_Type := 0;

        Siguiente_Instante : Time;
        Intervalo : Time_Span := Milliseconds(300);

        Auto : Boolean := True;

    begin
      Siguiente_Instante := Big_Bang + Intervalo;

      loop
         Start_Activity ("Tarea_Velocidad");
         Auto := Selected_Mode.es_automatico;

         -- Prueba potencia del piloto
         Read_Power (Current_Pw);  -- lee la potencia de motor indicada por el piloto

         -- transfiere la potencia/velocidad a la aeronave
         Calculated_S := Speed_Samples_type (float (Current_Pw) * 1.2); -- aplicar fórmula

         -- modificadores por inclinacion
         Pitch_Roll_Command.leer_pitch_roll (Current_pitch, Current_roll);
         if (Current_pitch > 0 and Current_roll /= 0) then
            Calculated_S := Calculated_S + 200;
         elsif (Current_pitch > 0) then
            Calculated_S := Calculated_S + 150;
         elsif (Current_roll /= 0) then
            Calculated_S := Calculated_S + 100;
         end if;

         -- limites y avisos de velocidad (ahora protegidos)
         if (Calculated_S >= 1000) then
            Light_2 (On);
            Calculated_S := 1000;
         elsif (Calculated_S <= 300) then
            Light_2 (On);
            Calculated_S := 300;
         else
            Light_2 (Off);
         end if;

         if Auto then 
            Current_Speed_Altitude.escribir_speed(Calculated_S);
         end if;

         -- Comprueba la velocidad real de la aeronave
         Current_Speed_Altitude.leer_speed (Current_S);        -- lee la velocidad actual de la aeronave de forma segura

         -- Deja los datos en el registro de estado para la tarea Display
         Status_Record.actualizar_velocidad (Current_Pw, Current_S);

         Finish_Activity ("Tarea_Velocidad");
         delay until Siguiente_Instante;
         Siguiente_Instante := Siguiente_Instante + Intervalo;
      end loop;

    end Tarea_Velocidad;

end Speed;
