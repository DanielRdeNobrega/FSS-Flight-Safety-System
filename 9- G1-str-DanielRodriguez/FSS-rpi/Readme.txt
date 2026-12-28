FSS en Raspberry Pi (Rasp-Ex)

  make
  sudo ./main                  (Ctrl+C para parar)
  sudo taskset -c 0 ./main     (un solo nucleo, como en el simulador)

Cambiado respecto a la P2:
  lib/devicesfss_v1.adb        dispositivos reales (antes, tablas de Testing_3)
  lib/kernel-serial_output.*   sustituye a la salida serie de ORK
  src/protected/interrupt_handler.adb  consulta el pulsador cada 50 ms
  src/fss.adb                  sin Button_Interrupt ni espera activa
  lib/devices.c, devices.h, devices_a.ads  getDistance con limite, setServoAngle
  gnat.adc                     sin No_Asynchronous_Control ni Max_Tasks

Comprobar en la placa (constantes al principio de devicesfss_v1.adb):
  1. Canales del ADC: luz 0, potencia 2, altitud 3 (usar test_all_ADC del ej. 1)
  2. Que mas luz da un valor mayor en el canal 0
  3. Que inclinar el acelerometro mueve pitch y roll en el sentido esperado

Manejo:
  ultrasonidos: 10 cm = 1000 m (desde 50 cm no hay obstaculo)
  deslizante:   altitud 0..12000 m
  infrarrojo:   detecta = piloto presente
