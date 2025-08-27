package interfaces;

import model.Usuario;
import java.util.List;

public interface UsuarioDAO {

    /**
     * Autentica un usuario por correo o cédula y contraseña
     */
    Usuario autenticar(String identificador, String contrasena);

    Usuario validarCredenciales(String cedula, String contrasena);

    /**
     * Registra un nuevo usuario en el sistema
     */
    boolean registrar(Usuario usuario);

    /**
     * Obtiene todos los usuarios del sistema
     */
    List<Usuario> obtenerTodos();



    /**
     * Obtiene un usuario por su ID
     */
    Usuario obtenerPorId(int idUsuario);

    /**
     * Obtiene un usuario por su correo electrónico
     */
    Usuario obtenerPorCorreo(String correo);

    /**
     * Obtiene un usuario por su cédula
     */
    Usuario obtenerPorCedula(String cedula);

    /**
     * Obtiene usuarios por rol
     */
    List<Usuario> obtenerPorRol(int idRol);

    /**
     * Obtiene usuarios por centro de salud
     */
    List<Usuario> obtenerPorCentroSalud(int idCentroSalud);

    /**
     * Actualiza los datos de un usuario
     */
    boolean actualizar(Usuario usuario);

    /**
     * Actualiza la contraseña de un usuario
     */
    boolean actualizarContrasena(int idUsuario, String nuevaContrasena);

    /**
     * Activa o desactiva un usuario
     */
    boolean cambiarEstado(int idUsuario, boolean activo);

    /**
     * Elimina un usuario del sistema
     */
    boolean eliminar(int idUsuario);

    /**
     * Verifica si existe un usuario con el correo especificado
     */
    boolean existeCorreo(String correo);

    /**
     * Verifica si existe un usuario con la cédula especificada
     */
    boolean existeCedula(String cedula);

    /**
     * Busca usuarios por criterio (nombre, apellido, correo, cedula)
     */
    List<Usuario> buscar(String criterio, String valor);
}