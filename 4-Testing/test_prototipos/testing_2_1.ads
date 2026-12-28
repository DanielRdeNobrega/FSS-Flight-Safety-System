with Ada.Real_Time; use Ada.Real_Time;
with devicesfss_v1; use devicesfss_v1;

package Testing_2_1 is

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
         ( -- Iteraciones 0-59: ZONA SEGURA (>4000m). Acercamiento progresivo.
           8000,7800,7500,7200,7000, 6800,6500,6300,6000,5800,
           5700,5600,5500,5400,5300, 5200,5100,5000,4900,4800,
           4700,4600,4500,4400,4300, 4200,4100,4050,4020,4010,
           8000,7800,7500,7200,7000, 6800,6500,6300,6000,5800,
           5700,5600,5500,5400,5300, 5200,5100,5000,4900,4800,
           4700,4600,4500,4400,4300, 4200,4100,4050,4020,4010,
           -- Iteraciones 60-119: ALARMA 2 (<4000m).
           3900,3800,3700,3600,3500, 3400,3300,3200,3100,3000,
           2950,2900,2850,2800,2750, 2700,2650,2600,2550,2500,
           2450,2400,2350,2300,2250, 2200,2150,2100,2050,2010,
           3900,3800,3700,3600,3500, 3400,3300,3200,3100,3000,
           2950,2900,2850,2800,2750, 2700,2650,2600,2550,2500,
           2450,2400,2350,2300,2250, 2200,2150,2100,2050,2010,
           -- Iteraciones 120-179: ALARMA 4 (<2000m) y EVASIÓN (<1000m).
           1900,1800,1700,1600,1500, 1400,1300,1200,1100,1050,
           0950,0900,0850,0800,0750, 0700,0650,0600,0550,0500, -- Entra el Roll=40 automático
           0550,0600,0650,0700,0800, 0900,1000,1100,1200,1300,
           1900,1800,1700,1600,1500, 1400,1300,1200,1100,1050,
           0950,0900,0850,0800,0750, 0700,0650,0600,0550,0500,
           0550,0600,0650,0700,0800, 0900,1000,1100,1200,1300,
           -- Iteraciones 180-299: RECUPERACIÓN y vuelta a crucero.
           1400,1500,1600,1700,1800, 1900,2000,2100,2200,2400,
           others => 5000 );

    cantidad_datos_Light: constant := 300;
    type Indice_Secuencia_Light is mod cantidad_datos_Light;
    type tipo_Secuencia_Light is array (Indice_Secuencia_Light) of Light_Samples_Type;
    Light_Intensity_Simulation: tipo_Secuencia_Light := (others => 700);

    cantidad_datos_Joystick: constant := 300;
    type Indice_Secuencia_Joystick is mod cantidad_datos_Joystick;
    type tipo_Secuencia_Joystick is array (Indice_Secuencia_Joystick) of Joystick_Samples_Type;
    Joystick_Simulation: tipo_Secuencia_Joystick := 
         ( -- Iteraciones 0-59: Zona muerta extensa (temblores del piloto entre -3 y +3)
           (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01), (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01),
           (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01), (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01),
           (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01), (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01),
           (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01), (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01),
           (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01), (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01),
           (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01), (+02,-02),(-02,+02),(+03,-03),(-03,+03),(+01,-01),
           -- Resto del vuelo nivelado
           others => (+00, +00) );

    cantidad_datos_Power: constant := 300;
    type Indice_Secuencia_Power is mod cantidad_datos_Power;
    type tipo_Secuencia_Power is array (Indice_Secuencia_Power) of Power_Samples_Type;
    Power_Simulation: tipo_Secuencia_Power := 
         ( -- Iteraciones 0-59: Deceleración brusca a pérdida (<300)
           300,250,200,150,100, 080,060,050,050,050, 050,050,050,050,050, 050,050,050,050,050,
           050,050,050,050,050, 050,050,050,050,050, 050,050,050,050,050, 050,050,050,050,050,
           050,050,050,050,050, 050,050,050,050,050, 050,050,050,050,050, 050,050,050,050,050,
           -- Iteraciones 60-179: Aceleración progresiva hasta sobrepasar límite seguro (>1000)
           100,150,200,300,400, 500,550,600,650,700, 750,800,850,900,950, 980,980,980,980,980,
           980,980,980,980,980, 980,980,980,980,980, 980,980,980,980,980, 980,980,980,980,980,
           980,980,980,980,980, 980,980,980,980,980, 980,980,980,980,980, 980,980,980,980,980,
           980,980,980,980,980, 980,980,980,980,980, 980,980,980,980,980, 980,980,980,980,980,
           980,980,980,980,980, 980,980,980,980,980, 980,980,980,980,980, 980,980,980,980,980,
           -- Iteraciones 180-299: Velocidad estabilizada.
           others => 450 );

    cantidad_datos_PilotPresence: constant := 300;
    type Indice_Secuencia_PilotPresence is mod cantidad_datos_PilotPresence;
    type tipo_Secuencia_PilotPresence is array (Indice_Secuencia_PilotPresence) of PilotPresence_Samples_Type;
    PilotPresence_Simulation: tipo_Secuencia_PilotPresence := (others => 1);

    cantidad_datos_PilotButton: constant := 300;
    type Indice_Secuencia_PilotButton is mod cantidad_datos_PilotButton;
    type tipo_Secuencia_PilotButton is array (Indice_Secuencia_PilotButton) of PilotButton_Samples_Type;
    PilotButton_Simulation: tipo_Secuencia_PilotButton := (others => 0);

end Testing_2_1;