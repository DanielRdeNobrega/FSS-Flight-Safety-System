-----------------------------------------------------------------------
-- devicesFSS_V1 para la Raspberry Pi (placa Rasp-Ex)
-- Misma especificacion que en el simulador; el cuerpo usa Devices_A.
--
--   Distancia        -> ultrasonidos (1 cm = 100 m)
--   Luz exterior     -> ADC canal 0 (LDR)
--   Potencia piloto  -> ADC canal 2 (potenciometro)
--   Altitud          -> ADC canal 3 (deslizante, 0..12000 m)
--   Joystick         -> acelerometro MPU6050 (x = pitch, y = roll)
--   Presencia piloto -> infrarrojo (detecta = presente)
--   Boton de modo    -> pulsador
--   Pitch            -> servomotor (-90..90 -> 0..180)
--   Luz 1 / Luz 2    -> LED rojo / LED amarillo
--   Velocidad, Roll  -> variables (no hay dispositivo)
--   Alarma, Display  -> pantalla
-----------------------------------------------------------------------
with Kernel.Serial_Output; use Kernel.Serial_Output;
with Tools; use Tools;
with Devices_A; use Devices_A;

package body devicesFSS_V1 is

   -- Canales y escalas: ajustar aqui segun la placa
   Canal_Luz      : constant := 0;
   Canal_Potencia : constant := 2;
   Canal_Altitud  : constant := 3;
   Metros_Por_Cm  : constant Float := 100.0;
   Altitud_Maxima : constant := 12000;

   -- Estado de la aeronave que no tiene sensor propio
   Velocidad : Speed_Samples_Type := 0;
   Cabeceo   : Pitch_Samples_Type := 0;
   Alabeo    : Roll_Samples_Type  := 0;
   pragma Atomic (Velocidad);
   pragma Atomic (Cabeceo);
   pragma Atomic (Alabeo);

   function Leer_ADC (Canal : Integer) return Integer is
   begin
      return Integer'Max (0, Integer'Min (1023, read_single_ADC_sensor_A (Canal)));
   end Leer_ADC;

   function Limitar (V : Integer) return Integer is
   begin
      return Integer'Max (-90, Integer'Min (90, V));
   end Limitar;

   ------------------------------------------------------------ Entradas

   procedure Read_Distance (D: out Distance_Samples_Type) is
      Cm : constant Float := Float (getDistance_A);
   begin
      -- Sin eco o fuera de rango: no hay obstaculo
      if Cm < 0.0 or Cm * Metros_Por_Cm >= 9000.0 then
         D := 9000;
      else
         D := Distance_Samples_Type (Cm * Metros_Por_Cm);
      end if;
   end Read_Distance;

   procedure Read_Light_Intensity (L: out Light_Samples_Type) is
   begin
      L := Light_Samples_Type (Leer_ADC (Canal_Luz));
   end Read_Light_Intensity;

   procedure Read_Power (P: out Power_Samples_Type) is
   begin
      P := Power_Samples_Type (Leer_ADC (Canal_Potencia));
   end Read_Power;

   function Read_Altitude return Altitude_Samples_Type is
   begin
      return Altitude_Samples_Type
        (Leer_ADC (Canal_Altitud) * Altitud_Maxima / 1023);
   end Read_Altitude;

   procedure Read_Joystick (J: out Joystick_Samples_Type) is
   begin
      J (x) := Joystick_Samples_Values (Limitar (Read_Gyroscope_X_A));
      J (y) := Joystick_Samples_Values (Limitar (Read_Gyroscope_Y_A));
   end Read_Joystick;

   function Read_PilotPresence return PilotPresence_Samples_Type is
   begin
      if read_infrared_A = 0 then
         return 1;
      else
         return 0;
      end if;
   end Read_PilotPresence;

   function Read_PilotButton return PilotButton_Samples_Type is
   begin
      if read_button_A = 1 then
         return 1;
      else
         return 0;
      end if;
   end Read_PilotButton;

   ------------------------------------------------- Estado y actuadores

   function Read_Speed return Speed_Samples_Type is
   begin
      return Velocidad;
   end Read_Speed;

   procedure Set_Speed (P: in Speed_Samples_Type) is
   begin
      Velocidad := P;
   end Set_Speed;

   function Read_Pitch return Pitch_Samples_Type is
   begin
      return Cabeceo;
   end Read_Pitch;

   procedure Set_Aircraft_Pitch (P: in Pitch_Samples_Type) is
   begin
      Cabeceo := P;
      setServoAngle_A (Integer (P) + 90);
   end Set_Aircraft_Pitch;

   function Read_Roll return Roll_Samples_Type is
   begin
      return Alabeo;
   end Read_Roll;

   procedure Set_Aircraft_Roll (R: in Roll_Samples_Type) is
   begin
      Alabeo := R;
   end Set_Aircraft_Roll;

   procedure Light_1 (E: Light_States) is
      N : Integer;
   begin
      N := set_led_1_A (Boolean'Pos (E = On));
   end Light_1;

   procedure Light_2 (E: Light_States) is
      N : Integer;
   begin
      N := set_led_2_A (Boolean'Pos (E = On));
   end Light_2;

   procedure Alarm (v: Volume) is
   begin
      if v > 0 then
         Print_Chrono;
         Put ("%BEEP volumen" & Volume'Image (v));
      end if;
   end Alarm;

   ------------------------------------------------------------- Display

   procedure Linea (S : String) is
   begin
      Print_Chrono;
      Put ("..# " & S);
   end Linea;

   procedure Display_Altitude (A: in Altitude_Samples_Type) is
   begin
      Linea ("Altitude:" & Altitude_Samples_Type'Image (A));
   end Display_Altitude;

   procedure Display_Speed (S: in Speed_Samples_Type) is
   begin
      Linea ("Speed:" & Speed_Samples_Type'Image (S));
   end Display_Speed;

   procedure Display_Distance (D: in Distance_Samples_Type) is
   begin
      Linea ("Distance:" & Distance_Samples_Type'Image (D));
   end Display_Distance;

   procedure Display_Pitch (P: in Pitch_Samples_Type) is
   begin
      Linea ("Pitch:" & Pitch_Samples_Type'Image (P));
   end Display_Pitch;

   procedure Display_Roll (R: in Roll_Samples_Type) is
   begin
      Linea ("Roll:" & Roll_Samples_Type'Image (R));
   end Display_Roll;

   procedure Display_Light_Intensity (L: in Light_Samples_Type) is
   begin
      Linea ("Light_Intensity:" & Light_Samples_Type'Image (L));
   end Display_Light_Intensity;

   procedure Display_Pilot_Power (P: in Power_Samples_Type) is
   begin
      Linea ("Pilot_Power:" & Power_Samples_Type'Image (P));
   end Display_Pilot_Power;

   procedure Display_Joystick (J: in Joystick_Samples_Type) is
   begin
      Linea ("Joystick:" & Joystick_Samples_Values'Image (J (x))
             & Joystick_Samples_Values'Image (J (y)));
   end Display_Joystick;

   procedure Display_Pilot_Presence (PP: in PilotPresence_Samples_Type) is
   begin
      Linea ("Pilot" & PilotPresence_Samples_Type'Image (PP));
   end Display_Pilot_Presence;

   procedure Display_Pilot_Button (PB: in PilotButton_Samples_Type) is
   begin
      Linea ("Button" & PilotButton_Samples_Type'Image (PB));
   end Display_Pilot_Button;

   procedure Display_Message (M: in String) is
   begin
      Linea ("MSSG: " & M);
   end Display_Message;

   procedure Display_Clear is
   begin
      Put ("&");
   end Display_Clear;

   procedure Display_Cronometro (Origen: Ada.Real_Time.Time; Hora: Ada.Real_Time.Time) is
      use Ada.Real_Time;
   begin
      Print_Chrono;
      Put ("%Crono:" & Duration'Image (To_Duration (Hora - Origen)));
   end Display_Cronometro;

   Iniciado : Integer;

begin
   Iniciado := Init_Devices_A;
end devicesFSS_V1;
