with Kernel.Serial_Output; use Kernel.Serial_Output;
with Ada.Real_Time; use Ada.Real_Time;

with Tools; use Tools;
with devicesFSS_V1; use devicesFSS_V1;

with Pitch_Roll_Command;
with Current_Speed_Altitude;
with Status_Record;
with Selected_Mode;

package body Position_Altitude is

    task body Tarea_Altitud_Joystick is

        Current_J: Joystick_Samples_Type := (0,0);
        Target_Pitch: Pitch_Samples_Type := 0;
        Target_Roll: Roll_Samples_Type := 0;
        Aircraft_Pitch: Pitch_Samples_Type;
        Aircraft_Roll: Roll_Samples_Type;

        Current_A: Altitude_Samples_Type := 8000;

        Siguiente_Instante : Time;
        Intervalo : Time_Span := Milliseconds (200);

        Auto : Boolean := True;

    begin
         Siguiente_Instante := Big_Bang + Intervalo;

         loop
            Start_Activity ("Tarea_Altitud");
            Auto := Selected_Mode.es_automatico;

            -- Lee Joystick del piloto directamente desde el hardware
            Read_Joystick (Current_J);
            Target_Pitch := Pitch_Samples_Type (Current_J(x));
            Target_Roll  := Roll_Samples_Type (Current_J(y));

            -- Zonas muertas y limites maximos
            if (Target_Pitch >= -3 and Target_Pitch <= 3) then
               Target_Pitch := 0;
            elsif (Target_Pitch > 30) then
               Target_Pitch := 30;
            elsif (Target_Pitch < -30) then
               Target_Pitch := -30;
            end if;

            if (Target_Roll >= -3 and Target_Roll <= 3) then
               Target_Roll := 0;
            elsif (Target_Roll > 45) then
               Target_Roll := 45;
            elsif (Target_Roll < -45) then
               Target_Roll := -45;
            end if;

            -- Comprueba altitud de forma segura
            Current_Speed_Altitude.leer_altitude(Current_A);        -- lee la altitud de la aeronave

            if (Current_A < 2500 or Current_A > 9500) then
               Light_1 (On);
            else
               Light_1 (Off);
            end if;

            -- Limite inferior
            if (Current_A <= 2000) then
               Target_Roll := 0;
               if (Target_Pitch < 0) then Target_Pitch := 0; end if;

            -- Limite superior
            elsif (Current_A >= 10000) then
               Target_Roll := 0;
               if (Target_Pitch > 0) then Target_Pitch := 0; end if;
            end if;

            -- Aplicar mandos a los actuadores de forma segura
            -- (el alabeo se ignora mientras dura la maniobra de desvio)
            if Auto then
               Pitch_Roll_Command.escribir_pitch (Target_Pitch);
               Pitch_Roll_Command.escribir_roll (Target_Roll);
            end if;

            Pitch_Roll_Command.leer_pitch_roll (Aircraft_Pitch, Aircraft_Roll);

            -- Deja los datos en el registro de estado para la tarea Display
            Status_Record.actualizar_mandos (Current_J, Aircraft_Pitch, Aircraft_Roll);
            Status_Record.actualizar_altitud (Current_A);

            Finish_Activity ("Tarea_Altitud");
            delay until Siguiente_Instante;
            Siguiente_Instante := Siguiente_Instante + Intervalo;
         end loop;

    end Tarea_Altitud_Joystick;

end Position_Altitude;
