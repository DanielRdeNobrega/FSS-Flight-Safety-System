-----------------------------------------------------------------------
-- Collision 
-- Tarea_Collision : Prio 12, cada 250 ms. Detecta obstaculos, calcula el
-- tiempo de colision, avisa con alarma sonora y realiza la maniobra de
-- desvio.
-----------------------------------------------------------------------
package Collision is
private
    task Tarea_Collision is
       pragma priority (12);
    end Tarea_Collision;
end Collision;
