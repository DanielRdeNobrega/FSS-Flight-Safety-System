-----------------------------------------------------------------------
-- Speed
-- Tarea_Velocidad : Prio 10, cada 300 ms. Monitoriza la potencia del
-- piloto, ajusta la velocidad y controla la Luz 2.
-----------------------------------------------------------------------
package Speed is
private
    task Tarea_Velocidad is
      pragma priority (10);
    end Tarea_Velocidad;
end Speed;
