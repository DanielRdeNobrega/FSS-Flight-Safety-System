with Ada.Real_Time; use Ada.Real_Time;
with devicesfss_v1; use devicesfss_v1;

package Testing_3_1 is

    WCET_Distance: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_Light: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_Joystick: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_PilotPresence: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_PilotButton: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
    WCET_Power: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(4);
    WCET_Speed: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(7);
    WCET_Altitude: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(18);
    WCET_Pitch: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(20);
    WCET_Roll: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(18);
    WCET_Display: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(15);
    WCET_Alarm: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);

    cantidad_datos_Distancia: constant := 300;
    type Indice_Secuencia_Distancia is mod cantidad_datos_Distancia;
    type tipo_Secuencia_Distancia is array (Indice_Secuencia_Distancia) of Distance_Samples_Type;
    Distance_Simulation: tipo_Secuencia_Distancia := 
         ( -- Iteraciones 0-50: Zona segura (>5000m)
           8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000,
           8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000,
           8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000,
           8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000,
           8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000, 8000,
           -- Iteraciones 51-120: Acercamiento gradual. Salta Alarma (TTC < 10s) y Maniobra (TTC < 5s, Roll = 45° por 3s)
           4800, 4600, 4400, 4200, 4000, 3800, 3600, 3400, 3200, 3000,
           2800, 2600, 2400, 2200, 2000, 1800, 1600, 1400, 1200, 1000,
           900,  800,  700,  600,  500,  400,  300,  250,  200,  150,
           150,  200,  300,  400,  500,  600,  700,  800,  900,  1000,
           1200, 1400, 1600, 1800, 2000, 2200, 2400, 2600, 2800, 3000,
           3500, 4000, 4500, 5000, 5500, 6000, 6500, 7000, 7500, 8000,
           -- Iteraciones 121-299: Vuelta a zona segura y estabilización
           others => 8000 );

    cantidad_datos_Light: constant := 300;
    type Indice_Secuencia_Light is mod cantidad_datos_Light;
    type tipo_Secuencia_Light is array (Indice_Secuencia_Light) of Light_Samples_Type;
    Light_Intensity_Simulation: tipo_Secuencia_Light := (others => 700); -- Visibilidad normal (>500)

    cantidad_datos_Joystick: constant := 300;
    type Indice_Secuencia_Joystick is mod cantidad_datos_Joystick;
    type tipo_Secuencia_Joystick is array (Indice_Secuencia_Joystick) of Joystick_Samples_Type;
    Joystick_Simulation: tipo_Secuencia_Joystick := (others => (0, 0));

    cantidad_datos_Power: constant := 300;
    type Indice_Secuencia_Power is mod cantidad_datos_Power;
    type tipo_Secuencia_Power is array (Indice_Secuencia_Power) of Power_Samples_Type;
    Power_Simulation: tipo_Secuencia_Power := (others => 500); -- Velocidad moderada constante (~600 km/h)

    cantidad_datos_PilotPresence: constant := 300;
    type Indice_Secuencia_PilotPresence is mod cantidad_datos_PilotPresence;
    type tipo_Secuencia_PilotPresence is array (Indice_Secuencia_PilotPresence) of PilotPresence_Samples_Type;
    PilotPresence_Simulation: tipo_Secuencia_PilotPresence := (others => 1); -- Piloto presente

    cantidad_datos_PilotButton: constant := 300;
    type Indice_Secuencia_PilotButton is mod cantidad_datos_PilotButton;
    type tipo_Secuencia_PilotButton is array (Indice_Secuencia_PilotButton) of PilotButton_Samples_Type;
    PilotButton_Simulation: tipo_Secuencia_PilotButton := (others => 0);

end Testing_3_1;