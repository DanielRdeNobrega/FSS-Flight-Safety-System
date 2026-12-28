package body Status_Record is

   protected Registro is
      pragma Priority (12);
      procedure actualizar_velocidad (Potencia  : in Power_Samples_Type; Velocidad : in Speed_Samples_Type);
      procedure actualizar_mandos (Joystick : in Joystick_Samples_Type; Pitch    : in Pitch_Samples_Type; Roll     : in Roll_Samples_Type);
      procedure actualizar_altitud (Altitud : in Altitude_Samples_Type);
      procedure actualizar_colision (Distancia : in Distance_Samples_Type; Aviso     : in Aviso_Colision_Type);
      procedure leer (Estado : out Estado_Type);
   private
      Datos : Estado_Type;
   end Registro;

   protected body Registro is
      procedure actualizar_velocidad (Potencia  : in Power_Samples_Type; Velocidad : in Speed_Samples_Type) is
      begin
         Datos.Potencia  := Potencia;
         Datos.Velocidad := Velocidad;
      end actualizar_velocidad;

      procedure actualizar_mandos (Joystick : in Joystick_Samples_Type; Pitch    : in Pitch_Samples_Type; Roll     : in Roll_Samples_Type) is
      begin
         Datos.Joystick := Joystick;
         Datos.Pitch    := Pitch;
         Datos.Roll     := Roll;
      end actualizar_mandos;

      procedure actualizar_altitud (Altitud : in Altitude_Samples_Type) is
      begin
         Datos.Altitud   := Altitud;
      end actualizar_altitud;

      procedure actualizar_colision (Distancia : in Distance_Samples_Type; Aviso     : in Aviso_Colision_Type) is
      begin
         Datos.Distancia := Distancia;
         Datos.Colision  := Aviso;
      end actualizar_colision;

      procedure leer (Estado : out Estado_Type) is
      begin
         Estado := Datos;
      end leer;
   end Registro;

   -- Envoltorios publicos
   procedure actualizar_velocidad (Potencia : in Power_Samples_Type; Velocidad : in Speed_Samples_Type) is
   begin
      Registro.actualizar_velocidad (Potencia, Velocidad);
   end actualizar_velocidad;

   procedure actualizar_mandos (Joystick : in Joystick_Samples_Type; Pitch : in Pitch_Samples_Type; Roll : in Roll_Samples_Type) is
   begin
      Registro.actualizar_mandos (Joystick, Pitch, Roll);
   end actualizar_mandos;

   procedure actualizar_altitud (Altitud : in Altitude_Samples_Type) is
   begin
      Registro.actualizar_altitud (Altitud);
   end actualizar_altitud;

   procedure actualizar_colision (Distancia : in Distance_Samples_Type; Aviso : in Aviso_Colision_Type) is
   begin
      Registro.actualizar_colision (Distancia, Aviso);
   end actualizar_colision;

   procedure leer (Estado : out Estado_Type) is
   begin
      Registro.leer (Estado);
   end leer;

end Status_Record;
