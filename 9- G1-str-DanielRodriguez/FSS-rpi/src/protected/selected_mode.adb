package body Selected_Mode is

   protected Modo is
      pragma Priority (12);

      procedure conmutar_modo;
      function es_automatico return Boolean;
   private
      Automatico : Boolean := True;
   end Modo;

   protected body Modo is

      procedure conmutar_modo is
      begin
         Automatico := not Automatico;
      end conmutar_modo;

      function es_automatico return Boolean is
      begin
         return Automatico;
      end es_automatico;

   end Modo;

   -- Envoltorios publicos
   procedure conmutar_modo is
   begin
      Modo.conmutar_modo;
   end conmutar_modo;

   function es_automatico return Boolean is
   begin
      return Modo.es_automatico;
   end es_automatico;

end Selected_Mode;