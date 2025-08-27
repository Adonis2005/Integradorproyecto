package interfaces;

import model.Vacuna;
import java.util.List;
import java.util.Map;

public interface VacunaDAO {

    /**
     * Registra una nueva vacuna en el sistema
     * @param vacuna Objeto Vacuna con los datos a registrar
     * @return true si se registró exitosamente, false en caso contrario
     */
    boolean registrar(Vacuna vacuna);

    /**
     * Obtiene una vacuna por su ID
     * @param idVacuna ID de la vacuna
     * @return Vacuna encontrada o null si no existe
     */
    Vacuna obtenerPorId(int idVacuna);

    List<Vacuna> obtenerTodasVacunas();

    Vacuna obtenerVacunaPorId(int idVacuna);

    List<Vacuna> obtenerVacunasPorEdad(int edadEnMeses);

    boolean registrarVacuna(Vacuna vacuna);

    boolean actualizarVacuna(Vacuna vacuna);


    boolean eliminarVacuna(int idVacuna);

    /**
     * Obtiene una vacuna por su nombre
     * @param nombre Nombre de la vacuna
     * @return Vacuna encontrada o null si no existe
     */
    Vacuna obtenerPorNombre(String nombre);

    List<Vacuna> obtenerActivas();

    /**
     * Obtiene todas las vacunas del sistema
     * @return Lista de todas las vacunas
     */
    List<Vacuna> obtenerTodas();

    /**
     * Obtiene vacunas por edad recomendada
     * @param edadMeses Edad en meses
     * @return Lista de vacunas recomendadas para esa edad
     */
    List<Vacuna> obtenerPorEdad(int edadMeses);

    /**
     * Obtiene vacunas que requieren múltiples dosis
     * @return Lista de vacunas con más de una dosis
     */
    List<Vacuna> obtenerMultidosis();

    /**
     * Actualiza los datos de una vacuna
     * @param vacuna Vacuna con los datos actualizados
     * @return true si se actualizó exitosamente, false en caso contrario
     */
    boolean actualizar(Vacuna vacuna);

    /**
     * Activa o desactiva una vacuna
     * @param idVacuna ID de la vacuna
     * @param activa true para activar, false para desactivar
     * @return true si se actualizó exitosamente, false en caso contrario
     */
    boolean cambiarEstado(int idVacuna, boolean activa);

    /**
     * Elimina una vacuna del sistema
     * @param idVacuna ID de la vacuna a eliminar
     * @return true si se eliminó exitosamente, false en caso contrario
     */
    boolean eliminar(int idVacuna);

    /**
     * Verifica si existe una vacuna con el nombre especificado
     * @param nombre Nombre a verificar
     * @return true si existe, false en caso contrario
     */
    boolean existeNombre(String nombre);

    /**
     * Busca vacunas por criterio
     * @param criterio Criterio de búsqueda (nombre, descripcion)
     * @param valor Valor a buscar
     * @return Lista de vacunas que coinciden con el criterio
     */
    List<Vacuna> buscar(String criterio, String valor);

    /**
     * Obtiene el conteo total de vacunas activas
     * @return Número total de vacunas activas
     */
    int contarActivas();

    /**
     * Obtiene estadísticas de aplicación de vacunas
     * @return Lista con estadísticas de cada vacuna
     */
    List<Map<String, Object>> obtenerEstadisticasAplicacion();
}