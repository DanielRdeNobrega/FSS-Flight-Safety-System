with Kernel.Serial_Output; use Kernel.Serial_Output;
with Ada.Real_Time; use Ada.Real_Time;

with Tools; use Tools;
with devicesFSS_V1; use devicesFSS_V1;

with Pitch_Roll_Command;
with Current_Speed_Altitude;
with Status_Record;
with Selected_Mode;

package body Collision is

    task body Tarea_Collision is

        Current_D  : Distance_Samples_Type := 0;
        Current_S  : Speed_Samples_Type := 0;
        Current_L  : Light_Samples_Type := 0;
        Pilot_Pres : PilotPresence_Samples_Type := 1;

        Speed_MS           : Float := 0.0;
        Time_To_Collision  : Float := 9999.0;
        Alarm_Threshold    : Float := 10.0;
        Maneuver_Threshold : Float := 5.0;

        -- Control de la maniobra (3 segundos / 250 ms = 12 ciclos)
        Ticks_Maniobra  : Integer := 0;
        Recien_Iniciada : Boolean := False;

        -- Aviso que se deja en el registro de estado
        Alarma_Activa : Boolean := False;
        Aviso_Col : Status_Record.Aviso_Colision_Type := Status_Record.Sin_Riesgo;

        -- Control de tiempo de la tarea cíclica
        Siguiente_Instante : Time;
        Intervalo : Time_Span := Milliseconds (250); -- h. Detección cada 250 ms

        Auto : Boolean := True;

    begin
        Siguiente_Instante := Big_Bang + Intervalo;

        loop
            Start_Activity ("Tarea_Collision");
            Auto := Selected_Mode.es_automatico;
            Recien_Iniciada := False;
            Alarma_Activa := False;

            -- a. Detectar presencia de obstáculos y medir distancia
            Read_Distance (Current_D);

            -- b. Valor superior a 5000 significa que no hay obstáculo
            if (Current_D <= 5000) then

                -- Leemos el resto de valores necesarios usando el objeto protegido
                Current_Speed_Altitude.leer_speed (Current_S);

                Read_Light_Intensity (Current_L);
                Pilot_Pres := Read_PilotPresence;

                -- e. Si visibilidad < 500 o el piloto no está presente, se amplían los umbrales
                if (Current_L < 500 or Pilot_Pres = 0) then
                    Alarm_Threshold := 15.0;
                    Maneuver_Threshold := 10.0;
                else
                    Alarm_Threshold := 10.0;
                    Maneuver_Threshold := 5.0;
                end if;

                -- f. Cálculo de tiempo para colisión (Distancia / Velocidad)
                if (Current_S > 0) then
                    -- Convertimos Km/h a m/s dividiendo entre 3.6
                    Speed_MS := Float(Current_S) / 3.6;
                    Time_To_Collision := Float(Current_D) / Speed_MS;
                else
                    Time_To_Collision := 9999.0; -- Si la velocidad es 0, no hay colisión inminente
                end if;

                -- d. Iniciar desvío automático si se cruza el umbral de maniobra
                -- i. Se evalúa de inmediato para no superar los 80ms desde la activación de tarea
                if (Auto and Ticks_Maniobra = 0 and Time_To_Collision < Maneuver_Threshold) then
                    Ticks_Maniobra := 12; -- 12 iteraciones de 250ms = 3 segundos
                    Recien_Iniciada := True;
                    Pitch_Roll_Command.maniobra_desvio (True);
                end if;

                -- c. Avisar con alarma sonora si se cruza umbral de alarma
                -- (sigue sonando también durante la maniobra)
                if (Time_To_Collision < Alarm_Threshold) then
                    Alarma_Activa := True;
                    Alarm (4);
                end if;
            end if;

            -- g. Ejecución y control de la maniobra
            -- Si estamos en medio de una maniobra (aunque Current_D > 5000), debemos completarla
            if (Ticks_Maniobra > 0 and not Recien_Iniciada) then
                Ticks_Maniobra := Ticks_Maniobra - 1;

                -- Al finalizar los 3 segundos (0 ticks), estabilizamos el alabeo
                if (Ticks_Maniobra = 0) then
                    Pitch_Roll_Command.maniobra_desvio (False);
                end if;
            end if;

            -- Deja la distancia y el aviso en el registro de estado para la tarea Display
            if (Ticks_Maniobra > 0) then
               Aviso_Col := Status_Record.Desvio_Activo;
            elsif (Alarma_Activa) then
               Aviso_Col := Status_Record.Alarma_Colision;
            else
               Aviso_Col := Status_Record.Sin_Riesgo;
            end if;
            Status_Record.actualizar_colision (Current_D, Aviso_Col);

            Finish_Activity ("Tarea_Collision");
            delay until Siguiente_Instante;
            Siguiente_Instante := Siguiente_Instante + Intervalo;
         end loop;

    end Tarea_Collision;

end Collision;
