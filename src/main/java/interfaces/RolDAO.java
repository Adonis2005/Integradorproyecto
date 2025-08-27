package interfaces;

import model.Rol;
import java.util.List;

public interface RolDAO {
    List<Rol> obtenerTodosRoles();
    Rol obtenerRolPorId(int idRol);
    boolean crearRol(Rol rol);
    boolean actualizarRol(Rol rol);
    boolean eliminarRol(int idRol);
    Rol obtenerRolPorNombre(String nombre);
}
