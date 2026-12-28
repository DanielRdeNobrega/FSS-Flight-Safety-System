package body Pitch_Roll_Command is

   protected Estado is
      pragma Priority (12);
      procedure leer_pitch_roll (Pitch : out Pitch_Samples_Type; Roll : out Roll_Samples_Type);
      procedure escribir_pitch (Pitch : in Pitch_Samples_Type);
      procedure escribir_roll (Roll : in Roll_Samples_Type);
      procedure maniobra_desvio (Activa : in Boolean);
   private
      Maniobra_Activa : Boolean := False;
   end Estado;

   protected body Estado is
      procedure leer_pitch_roll (Pitch : out Pitch_Samples_Type; Roll : out Roll_Samples_Type) is
      begin
         -- Lee de los sensores físicos de la aeronave
         Pitch := Read_Pitch;
         Roll  := Read_Roll;
      end leer_pitch_roll;

      procedure escribir_pitch (Pitch : in Pitch_Samples_Type) is
      begin
         Set_Aircraft_Pitch (Pitch);
      end escribir_pitch;

      procedure escribir_roll (Roll : in Roll_Samples_Type) is
      begin
         if not Maniobra_Activa then
            Set_Aircraft_Roll (Roll);
         end if;
      end escribir_roll;

      procedure maniobra_desvio (Activa : in Boolean) is
      begin
         Maniobra_Activa := Activa;
         if Activa then
            Set_Aircraft_Roll (45);
         else
            Set_Aircraft_Roll (0);
         end if;
      end maniobra_desvio;
   end Estado;

   -- Envoltorios publicos
   procedure leer_pitch_roll (Pitch : out Pitch_Samples_Type; Roll : out Roll_Samples_Type) is
   begin
      Estado.leer_pitch_roll (Pitch, Roll);
   end leer_pitch_roll;

   procedure escribir_pitch (Pitch : in Pitch_Samples_Type) is
   begin
      Estado.escribir_pitch (Pitch);
   end escribir_pitch;

   procedure escribir_roll (Roll : in Roll_Samples_Type) is
   begin
      Estado.escribir_roll (Roll);
   end escribir_roll;

   procedure maniobra_desvio (Activa : in Boolean) is
   begin
      Estado.maniobra_desvio (Activa);
   end maniobra_desvio;

end Pitch_Roll_Command;
