package interfaces;

import model.CentroSalud;
import java.util.List;

public interface CentroSaludDAO {
    List<CentroSalud> obtenerTodosCentros();
    CentroSalud obtenerCentroPorId(int idCentro);
    boolean crearCentro(CentroSalud centro);
    boolean actualizarCentro(CentroSalud centro);
    boolean eliminarCentro(int idCentro);
    List<CentroSalud> obtenerCentrosConGPS();
}
