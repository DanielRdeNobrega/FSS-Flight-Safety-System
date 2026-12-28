with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Float_Text_IO; use Ada.Float_Text_IO;
with Ada.Real_Time; use Ada.Real_Time;
with Devices_A; use Devices_A;

procedure control2 is

  -- Periodos de las tareas (cambiarlos para el apartado b)
  Periodo_T1 : constant Time_Span := Milliseconds (300);
  Periodo_T2 : constant Time_Span := Milliseconds (250);
  Periodo_T3 : constant Time_Span := Milliseconds (250);

  n: integer; -- variable para recibir valores de las funciones


  procedure Lanza_Tareas;

  procedure Lanza_Tareas is
    task t1;
    task t2;
    task t3;

    -- Task 1: ADC-3 > 600 enciende Led 1; ADC-0 < 250 enciende Led 2
    task body t1 is
       n : integer;
       Siguiente : Time := Clock;
    begin
       for i in 1 .. 20 loop
          if read_single_ADC_sensor_A (3) > 600 then
             n := set_led_1_A (1);
          else
             n := set_led_1_A (0);
          end if;

          if read_single_ADC_sensor_A (0) < 250 then
             n := set_led_2_A (1);
          else
             n := set_led_2_A (0);
          end if;

          Siguiente := Siguiente + Periodo_T1;
          delay until Siguiente;
       end loop;
       put_line ("termina t1");
    end t1;

    -- Task 2: servo segun el angulo en el eje X
    task body t2 is
       n, Angulo_X, Posicion : integer;
       Anterior : integer := -1;
       Siguiente : Time := Clock;
    begin
       for i in 1 .. 25 loop
          Angulo_X := Read_Gyroscope_X_A;

          if Angulo_X > 10 then
             Posicion := 150;
          elsif Angulo_X < -10 then
             Posicion := 30;
          else
             Posicion := 90;
          end if;

          -- moveServo bloquea 500 ms: solo se llama si cambia la posicion
          if Posicion /= Anterior then
             n := moveServo_A (Posicion);
             Anterior := Posicion;
          end if;

          Siguiente := Siguiente + Periodo_T2;
          delay until Siguiente;
       end loop;
       put_line ("termina t2");
    end t2;

    -- Task 3: mostrar distancia e infrarrojo
    task body t3 is
       Distancia : float;
       Infrarrojo : integer;
       Siguiente : Time := Clock;
    begin
       for i in 1 .. 25 loop
          Distancia := getDistance_A;
          Infrarrojo := read_infrared_A;

          put ("Distancia: "); put (Distancia, Fore => 1, Aft => 2, Exp => 0);
          put (" cm   Infrarrojo: "); put (Infrarrojo, Width => 1);
          New_Line;

          Siguiente := Siguiente + Periodo_T3;
          delay until Siguiente;
       end loop;
       put_line ("termina t3");
    end t3;

  begin
     Put_Line ("Cuerpo del procedimiento Lanza_Tareas ");
  end Lanza_Tareas;

begin
    put_line ("Arranca programa principal");
    n := Init_Devices_A;
    put_line ("Dispositivos inicializados");
    Lanza_Tareas;              -- no vuelve hasta que terminan las tres tareas
    n := close_devices_A;
end control2;
