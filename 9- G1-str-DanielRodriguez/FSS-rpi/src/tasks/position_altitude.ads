-----------------------------------------------------------------------
-- Position_Altitude
-- Tarea_Altitud_Joystick : Prio 11, cada 200 ms. Monitoriza el joystick,
-- restringe los limites de vuelo y controla la Luz 1.
-----------------------------------------------------------------------
package Position_Altitude is
private
    task Tarea_Altitud_Joystick is
       pragma priority (11);
    end Tarea_Altitud_Joystick;
end Position_Altitude;
