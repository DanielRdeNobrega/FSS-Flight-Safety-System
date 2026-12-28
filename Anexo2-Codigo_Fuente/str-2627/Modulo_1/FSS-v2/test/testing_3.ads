with Ada.Real_Time; use Ada.Real_Time;
with devicesfss_v1; use devicesfss_v1;

package Testing_3 is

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

    -- Velocidad fija a 720 km/h (Power = 600 -> 600 * 1.2 = 720 km/h = 200 m/s exactos)
    -- para que el calculo TTC = Distancia / 200 m/s sea exacto y verificable.
    Power_Simulation    : tipo_Secuencia_Power    := (others => 600);
    Joystick_Simulation : tipo_Secuencia_Joystick := (others => (0, 0));
    PilotButton_Simulation : tipo_Secuencia_PilotButton := (others => 0);

    ---------------------------------------------------------------------
    ------ DISTANCIA A OBSTACULOS (Velocidad aeronave = 200 m/s)
    ---------------------------------------------------------------------
    Distance_Simulation: tipo_Secuencia_Distancia :=
        -- [1s] Req 1j, 5a, 5b, 5h: Distancia 6500 (> 5000) -> No hay obstaculo
        (6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
        -- [2s] Req 5c, 5f: Dist = 1600m -> TTC = 8.0s (< 10s) -> Alarma sonora vol 4 (sin desvio)
         1600,1600,1600,1600,1600, 1600,1600,1600,1600,1600,
        -- [3s] Req 1d, 5d, 5g, 5i, 6c: Dist = 800m -> TTC = 4.0s (< 5s) -> Inicia desvio +45 (dura 3s: seg 3, 4 y 5)
         0800,0800,0800,0800,0800, 0800,0800,0800,0800,0800,
        -- [4s-6s] Req 1e, 5g, 6d: En segundo 3.0 pasa a MANUAL. Se completa/estabiliza el alabeo tras 3s.
        --         En [6s] obstaculo muy proximo (600m, TTC = 3.0s) en MANUAL -> Suena alarma, NO desvia.
         6000,6000,6000,6000,6000, 6000,6000,6000,6000,6000,
         6000,6000,6000,6000,6000, 6000,6000,6000,6000,6000,
         0600,0600,0600,0600,0600, 0600,0600,0600,0600,0600,
        -- [7s-8s] Req 5e (Baja visibilidad: Light = 300 < 500, vuelta a Automatico en 6.5s):
        --         Dist = 2600m -> TTC = 13.0s (< 15s ampliado) -> Alarma anticipada (sin desvio)
         2600,2600,2600,2600,2600, 2600,2600,2600,2600,2600,
         2600,2600,2600,2600,2600, 2600,2600,2600,2600,2600,
        -- [9s-11s] Req 5e (Piloto ausente: Presence = 0):
        --          Dist = 1600m -> TTC = 8.0s (< 10s ampliado) -> Maniobra de desvio anticipada +45 durante 3s
         1600,1600,1600,1600,1600, 1600,1600,1600,1600,1600,
         1600,1600,1600,1600,1600, 1600,1600,1600,1600,1600,
         1600,1600,1600,1600,1600, 1600,1600,1600,1600,1600,
        -- [12s-20s] Req 5b: Zona despejada (6500m) -> Estabiliza alabeo a 0 y apaga alarmas
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500,
         6500,6500,6500,6500,6500, 6500,6500,6500,6500,6500);

    ---------------------------------------------------------------------
    ------ LUMINOSIDAD Y PRESENCIA DEL PILOTO (Req 5e)
    ---------------------------------------------------------------------
    -- [7s-8s] (indices 60..79) Baja visibilidad (300 < 500)
    Light_Intensity_Simulation: tipo_Secuencia_Light :=
        (60 .. 79 => 300, others => 700);

    -- [9s-11s] (indices 80..109) Piloto ausente (0)
    PilotPresence_Simulation: tipo_Secuencia_PilotPresence :=
        (80 .. 109 => 0, others => 1);

end Testing_3;