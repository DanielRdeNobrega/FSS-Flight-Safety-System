with Ada.Real_Time; use Ada.Real_Time;
with devicesfss_v1; use devicesfss_v1;

package Testing_2 is

    ---------------------------------------------------------------------
    ------ Access time for devices
    ---------------------------------------------------------------------
    WCET_Distance      : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_Light         : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_Joystick      : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_PilotPresence : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_PilotButton   : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_Power         : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(4);
    WCET_Speed         : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(7);
    WCET_Altitude      : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(18);
    WCET_Pitch         : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(20);
    WCET_Roll          : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(18);
    WCET_Display       : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(15);
    WCET_Alarm         : constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);

    cantidad_datos_Distancia     : constant := 200;
    cantidad_datos_Light         : constant := 200;
    cantidad_datos_Joystick      : constant := 200;
    cantidad_datos_Power         : constant := 200;
    cantidad_datos_PilotPresence : constant := 200;
    cantidad_datos_PilotButton   : constant := 200;

    type Indice_Secuencia_Distancia     is mod cantidad_datos_Distancia;
    type Indice_Secuencia_Light         is mod cantidad_datos_Light;
    type Indice_Secuencia_Joystick      is mod cantidad_datos_Joystick;
    type Indice_Secuencia_Power         is mod cantidad_datos_Power;
    type Indice_Secuencia_PilotPresence is mod cantidad_datos_PilotPresence;
    type Indice_Secuencia_PilotButton   is mod cantidad_datos_PilotButton;

    type tipo_Secuencia_Distancia     is array (Indice_Secuencia_Distancia) of Distance_Samples_Type;
    type tipo_Secuencia_Light         is array (Indice_Secuencia_Light) of Light_Samples_Type;
    type tipo_Secuencia_Joystick      is array (Indice_Secuencia_Joystick) of Joystick_Samples_Type;
    type tipo_Secuencia_Power         is array (Indice_Secuencia_Power) of Power_Samples_Type;
    type tipo_Secuencia_PilotPresence is array (Indice_Secuencia_PilotPresence) of PilotPresence_Samples_Type;
    type tipo_Secuencia_PilotButton   is array (Indice_Secuencia_PilotButton) of PilotButton_Samples_Type;

    ---------------------------------------------------------------------
    ------ JOYSTICK: Prueba de Techo (10000m) y Suelo (2000m)
    ---------------------------------------------------------------------
    Joystick_Simulation: tipo_Secuencia_Joystick :=
        -- [1s-8s] Req 2h, 2i, 2j: Ascenso sostenido a +30 (+300 m/s desde 8000m).
        --         En [5s-6s] supera 9500m -> Enciende Luz 1.
        --         En [7s] alcanza 10000m -> Nivela nave (Pitch=0) e ignora el mando +30 del piloto.
        ((+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
         (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
         (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
         (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
         (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
         (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
         (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
         (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
        -- [9s-20s] Req 2e, 2f, 2g: Descenso continuo (-30 -> -300 m/s).
        --          Al bajar de 9500m apaga Luz 1; al bajar de 2500m vuelve a encender Luz 1;
        --          al llegar a 2000m nivela la aeronave (Pitch=0) e ignora el intento de seguir bajando.
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00),
         (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00), (-30,+00),(-30,+00),(-30,+00),(-30,+00),(-30,+00));

    -- Parametros constantes de crucero seguro para aislar el comportamiento de altitud
    Power_Simulation           : tipo_Secuencia_Power         := (others => 500);  -- 600 km/h
    Distance_Simulation        : tipo_Secuencia_Distancia     := (others => 6000); -- Sin obstaculos
    Light_Intensity_Simulation : tipo_Secuencia_Light         := (others => 700);  -- Buena visibilidad
    PilotPresence_Simulation   : tipo_Secuencia_PilotPresence := (others => 1);    -- Piloto presente
    PilotButton_Simulation     : tipo_Secuencia_PilotButton   := (others => 0);

end Testing_2;