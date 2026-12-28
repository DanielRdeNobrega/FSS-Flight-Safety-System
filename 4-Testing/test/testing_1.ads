with Ada.Real_Time; use Ada.Real_Time;
with devicesfss_v1; use devicesfss_v1;

package Testing_1 is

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
    ------ JOYSTICK (Cabeceo X, Alabeo Y)
    ---------------------------------------------------------------------
    Joystick_Simulation: tipo_Secuencia_Joystick :=
        -- [1s] Req 1a, 1b, 1f, 1g, 6e: Arranque a 8000m en Automatico. Zona muerta (+-3) -> Nave nivelada (0,0)
        ((+02,-02),(+03,+03),(-03,+01),(+00,+00),(-01,-03), (+02,+02),(+01,-01),(+00,+02),(-02,+00),(+01,+01),
        -- [2s] Req 2a, 2b, 2c, 4e: Cabeceo +20 -> Ascenso normal (+20) + incremento velocidad (+150 km/h)
         (+20,+00),(+20,+00),(+20,+00),(+20,+00),(+20,+00), (+20,+00),(+20,+00),(+20,+00),(+20,+00),(+20,+00),
        -- [3s] Req 1h, 2d: Cabeceo excesivo (+50) -> Recortado al limite maximo de +30
         (+50,+00),(+50,+00),(+50,+00),(+50,+00),(+50,+00), (+50,+00),(+50,+00),(+50,+00),(+50,+00),(+50,+00),
        -- [4s-6s] Req 1c, 1e, 6a, 6b, 6d, 6f: Conmutacion a Modo MANUAL (a los 3.0s).
        --         Aunque se mueve el joystick (-60, +40), los actuadores de Pitch/Roll NO se modifican
         (-60,+40),(-60,+40),(-60,+40),(-60,+40),(-60,+40), (-60,+40),(-60,+40),(-60,+40),(-60,+40),(-60,+40),
         (-60,+40),(-60,+40),(-60,+40),(-60,+40),(-60,+40), (-60,+40),(-60,+40),(-60,+40),(-60,+40),(-60,+40),
         (-60,+40),(-60,+40),(-60,+40),(-60,+40),(-60,+40), (-60,+40),(-60,+40),(-60,+40),(-60,+40),(-60,+40),
        -- [7s] Req 2b, 2c, 6c, 6f: Vuelta a Modo AUTOMATICO (a los 6.5s). Cabeceo -20 -> Descenso normal (-20)
         (-20,+00),(-20,+00),(-20,+00),(-20,+00),(-20,+00), (-20,+00),(-20,+00),(-20,+00),(-20,+00),(-20,+00),
        -- [8s] Req 3a, 3b, 3d, 3e, 4f: Alabeo +40 -> Supera +35 (aviso Display) + incremento velocidad (+100 km/h)
         (+00,+40),(+00,+40),(+00,+40),(+00,+40),(+00,+40), (+00,+40),(+00,+40),(+00,+40),(+00,+40),(+00,+40),
        -- [9s] Req 1h, 3c, 3e, 3f: Alabeo izquierda excesivo (-70) -> Recortado a -45 + aviso Display
         (+00,-70),(+00,-70),(+00,-70),(+00,-70),(+00,-70), (+00,-70),(+00,-70),(+00,-70),(+00,-70),(+00,-70),
        -- [10s] Req 4g: Cabeceo +20 y Alabeo +25 simultaneos -> Incremento velocidad (+200 km/h)
         (+20,+25),(+20,+25),(+20,+25),(+20,+25),(+20,+25), (+20,+25),(+20,+25),(+20,+25),(+20,+25),(+20,+25),
        -- [11s-20s] Req 2k, 3g: Nave nivelada (0,0) durante pruebas de saturacion de potencia
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00),
         (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00), (+00,+00),(+00,+00),(+00,+00),(+00,+00),(+00,+00));

    ---------------------------------------------------------------------
    ------ POTENCIA DE MOTORES
    ---------------------------------------------------------------------
    Power_Simulation: tipo_Secuencia_Power :=
        -- [1s-9s] Req 1i, 4a, 4b, 4h: Potencia 500 -> Velocidad base 600 km/h (500 * 1.2)
        (500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
        -- [10s] Potencia 600 (720 km/h) + cabeceo y alabeo simultaneo (+200) -> 920 km/h
         600,600,600,600,600, 600,600,600,600,600,
        -- [11s] Req 4c: Potencia 950 (950 * 1.2 = 1140) -> Saturacion a 1000 km/h + Enciende Luz 2
         950,950,950,950,950, 950,950,950,950,950,
        -- [12s-20s] Req 4d, 6d: En segundo 11.5 pasa a Manual. En [12s] potencia baja a 100 -> Alarma Luz 2
         100,100,100,100,100, 100,100,100,100,100,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500,
         500,500,500,500,500, 500,500,500,500,500);

    -- Sin obstaculos en este escenario (Req 5b: > 5000)
    Distance_Simulation        : tipo_Secuencia_Distancia     := (others => 6000);
    Light_Intensity_Simulation : tipo_Secuencia_Light         := (others => 700);
    PilotPresence_Simulation   : tipo_Secuencia_PilotPresence := (others => 1);
    PilotButton_Simulation     : tipo_Secuencia_PilotButton   := (others => 0);

end Testing_1;