with Kernel.Serial_Output; use Kernel.Serial_Output;
with Ada.Real_Time; use Ada.Real_Time;
with Tools; use Tools;
with devicesFSS_V1; use devicesFSS_V1;
with Status_Record; use Status_Record;
with Selected_Mode;

package body Display is

   task body Tarea_Display is

      Estado : Estado_Type;

      Siguiente_Instante : Time;
      Intervalo : Time_Span := Milliseconds (1000);

   begin
      Siguiente_Instante := Big_Bang + Intervalo;

      loop  
         Start_Activity ("Tarea_Display");

         -- Copia coherente del estado del sistema
         Status_Record.leer (Estado);

         Display_Altitude (Estado.Altitud);
         Display_Pilot_Power (Estado.Potencia);
         Display_Speed (Estado.Velocidad);
         Display_Joystick (Estado.Joystick);
         Display_Pitch (Estado.Pitch);
         Display_Roll (Estado.Roll);
         Display_Distance (Estado.Distancia);

         -- Mensajes de aviso para el piloto
         if (Estado.Altitud < 2500) then
            Display_Message ("Altitud baja (< 2500 m)");
         elsif (Estado.Altitud > 9500) then
            Display_Message ("Altitud alta (> 9500 m)");
         end if;

         if (Estado.Roll > 35 or Estado.Roll < -35) then 
            Display_Message("Alabeo excesivo (> 35 grados)"); 
         end if;

         case Estado.Colision is
            when Alarma_Colision => Display_Message ("Riesgo de colision");
            when Desvio_Activo   => Display_Message ("Maniobra de desvio en curso");
            when Sin_Riesgo      => null;
         end case;

         if Selected_Mode.es_automatico then
            Display_Message ("Modo automatico");
         else
            Display_Message ("Modo manual");
         end if;

         Finish_Activity ("Tarea_Display");
         delay until Siguiente_Instante;
         Siguiente_Instante := Siguiente_Instante + Intervalo;
      end loop;

   end Tarea_Display;

end Display;
