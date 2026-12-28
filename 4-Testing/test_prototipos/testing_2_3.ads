with Ada.Real_Time; use Ada.Real_Time;
with devicesfss_v1; use devicesfss_v1;

package Testing_2_3 is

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
    Distance_Simulation: tipo_Secuencia_Distancia := (others => 6500);

    cantidad_datos_Light: constant := 300;
    type Indice_Secuencia_Light is mod cantidad_datos_Light;
    type tipo_Secuencia_Light is array (Indice_Secuencia_Light) of Light_Samples_Type;
    Light_Intensity_Simulation: tipo_Secuencia_Light := (others => 700);

    cantidad_datos_Joystick: constant := 300;
    type Indice_Secuencia_Joystick is mod cantidad_datos_Joystick;
    type tipo_Secuencia_Joystick is array (Indice_Secuencia_Joystick) of Joystick_Samples_Type;
    Joystick_Simulation: tipo_Secuencia_Joystick := 
         ( -- Iteraciones 0-169: Desplome absoluto. Altitud se hunde cruzando todas las barreras.
           -- El software interviene anulando los comandos al cruzar los 2000 metros de altura.
           (-10,+05),(-15,+10),(-20,+15),(-25,+20),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25), (-30,+25),(-30,+25),(-30,+25),(-30,+25),(-30,+25),
           -- Iteraciones 170-299: Piloto recupera el sentido y tira hacia arriba con todo el recorrido
           (+10,+00),(+20,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
           (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
           (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00), (+30,+00),(+30,+00),(+30,+00),(+30,+00),(+30,+00),
           others => (+00, +00) );

    cantidad_datos_Power: constant := 300;
    type Indice_Secuencia_Power is mod cantidad_datos_Power;
    type tipo_Secuencia_Power is array (Indice_Secuencia_Power) of Power_Samples_Type;
    Power_Simulation: tipo_Secuencia_Power := (others => 500);

    cantidad_datos_PilotPresence: constant := 300;
    type Indice_Secuencia_PilotPresence is mod cantidad_datos_PilotPresence;
    type tipo_Secuencia_PilotPresence is array (Indice_Secuencia_PilotPresence) of PilotPresence_Samples_Type;
    PilotPresence_Simulation: tipo_Secuencia_PilotPresence := 
         ( -- 0-79: Piloto presente
           1,1,1,1,1, 1,1,1,1,1, 1,1,1,1,1, 1,1,1,1,1,
           1,1,1,1,1, 1,1,1,1,1, 1,1,1,1,1, 1,1,1,1,1,
           1,1,1,1,1, 1,1,1,1,1, 1,1,1,1,1, 1,1,1,1,1,
           1,1,1,1,1, 1,1,1,1,1, 1,1,1,1,1, 1,1,1,1,1,
           -- 80-169: Piloto ausente, salta la ALARMA 1 incesantemente
           0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0,
           0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0,
           0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0,
           0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0, 0,0,0,0,0,
           0,0,0,0,0, 0,0,0,0,0, 
           -- 170-299: Piloto recuperado, cesa la ALARMA 1
           others => 1 );

    cantidad_datos_PilotButton: constant := 300;
    type Indice_Secuencia_PilotButton is mod cantidad_datos_PilotButton;
    type tipo_Secuencia_PilotButton is array (Indice_Secuencia_PilotButton) of PilotButton_Samples_Type;
    PilotButton_Simulation: tipo_Secuencia_PilotButton := (others => 0);

end Testing_2_3;