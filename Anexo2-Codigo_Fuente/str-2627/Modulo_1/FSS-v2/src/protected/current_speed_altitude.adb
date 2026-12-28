package body Current_Speed_Altitude is

   protected Estado is
      pragma Priority (12);
      procedure leer_speed (Speed : out Speed_Samples_Type);
      procedure escribir_speed (Speed : in Speed_Samples_Type);
      procedure leer_altitude (Altitude : out Altitude_Samples_Type);
   end Estado;

   protected body Estado is
      procedure leer_speed (Speed : out Speed_Samples_Type) is
      begin
         Speed := Read_Speed;
      end leer_speed;

      procedure escribir_speed (Speed : in Speed_Samples_Type) is
      begin
         Set_Speed (Speed);
      end escribir_speed;

      procedure leer_altitude (Altitude : out Altitude_Samples_Type) is
      begin
         Altitude := Read_Altitude;
      end leer_altitude;
   end Estado;

   -- Envoltorios publicos
   procedure leer_speed (Speed : out Speed_Samples_Type) is
   begin
      Estado.leer_speed (Speed);
   end leer_speed;

   procedure escribir_speed (Speed : in Speed_Samples_Type) is
   begin
      Estado.escribir_speed (Speed);
   end escribir_speed;

   procedure leer_altitude (Altitude : out Altitude_Samples_Type) is
   begin
      Estado.leer_altitude (Altitude);
   end leer_altitude;

end Current_Speed_Altitude;
