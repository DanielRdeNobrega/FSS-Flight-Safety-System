-----------------------------------------------------------------------
-- Status_Record  (objeto protegido "Status Record" del diagrama)
--
-- Registro de estado del sistema. Las tareas de control (Speed,
-- Position_Altitude y Collision) dejan en el sus datos y la tarea
-- Display los lee para visualizarlos.
-----------------------------------------------------------------------
with devicesFSS_V1; use devicesFSS_V1;

package Status_Record is

   -- Avisos que las tareas dejan para que Display los muestre
   type Aviso_Colision_Type is (Sin_Riesgo, Alarma_Colision, Desvio_Activo);

   type Estado_Type is record
      Altitud   : Altitude_Samples_Type := Initial_Altitude;
      Potencia  : Power_Samples_Type    := 0;
      Velocidad : Speed_Samples_Type    := 0;
      Joystick  : Joystick_Samples_Type := (0, 0);
      Pitch     : Pitch_Samples_Type    := 0;
      Roll      : Roll_Samples_Type     := 0;
      Distancia : Distance_Samples_Type := 8000;
      Colision  : Aviso_Colision_Type   := Sin_Riesgo;
   end record;

   -- Escribe Speed
   procedure actualizar_velocidad (Potencia  : in Power_Samples_Type; Velocidad : in Speed_Samples_Type);

   -- Escribe Position_Altitude
   procedure actualizar_mandos (Joystick : in Joystick_Samples_Type; Pitch : in Pitch_Samples_Type; Roll : in Roll_Samples_Type);
   procedure actualizar_altitud (Altitud : in Altitude_Samples_Type);

   -- Escribe Collision
   procedure actualizar_colision (Distancia : in Distance_Samples_Type; Aviso : in Aviso_Colision_Type);

   -- Lee Display: copia coherente de todo el estado
   procedure leer (Estado : out Estado_Type);

end Status_Record;
