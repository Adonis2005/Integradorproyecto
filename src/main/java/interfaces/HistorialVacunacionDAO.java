package interfaces;

import model.HistorialVacunacion;

import java.sql.Date;
import java.util.List;
import java.util.Map;

public interface HistorialVacunacionDAO {

    /**
     * Registra una nueva aplicación de vacuna
     * @param historial Objeto HistorialVacunacion con los datos a registrar
     * @return true si se registró exitosamente, false en caso contrario
     */
    boolean registrar(HistorialVacunacion historial);

    /**
     * Obtiene un registro del historial por su ID
     * @param idHistorial ID del registro
     * @return Registro encontrado o null si no existe
     */
    HistorialVacunacion obtenerPorId(int idHistorial);

    /**
     * Obtiene el historial completo de vacunación de un niño
     * @param idNino ID del niño
     * @return Lista de registros de vacunación del niño
     */
    List<HistorialVacunacion> obtenerPorNino(int idNino);

    /**
     * Obtiene el historial de una vacuna específica para un niño
     * @param idNino ID del niño
     * @param idVacuna ID de la vacuna
     * @return Lista de registros de esa vacuna para el niño
     */
    List<HistorialVacunacion> obtenerPorNinoYVacuna(int idNino, int idVacuna);

    /**
     * Obtiene todas las vacunaciones realizadas por un médico
     * @param idMedico ID del médico
     * @return Lista de vacunaciones realizadas por el médico
     */
    List<HistorialVacunacion> obtenerPorMedico(int idMedico);

    /**
     * Obtiene vacunaciones por rango de fechas
     * @param fechaInicio Fecha de inicio (formato YYYY-MM-DD)
     * @param fechaFin Fecha de fin (formato YYYY-MM-DD)
     * @return Lista de vacunaciones en el período
     */
    List<HistorialVacunacion> obtenerPorFechas(Date fechaInicio, Date fechaFin);

    /**
     * Obtiene la última dosis aplicada de una vacuna para un niño
     * @param idNino ID del niño
     * @param idVacuna ID de la vacuna
     * @return Registro de la última dosis o null si no existe
     */
    HistorialVacunacion obtenerUltimaDosis(int idNino, int idVacuna);

    /**
     * Obtiene el número de dosis aplicadas de una vacuna para un niño
     * @param idNino ID del niño
     * @param idVacuna ID de la vacuna
     * @return Número de dosis aplicadas
     */
    int contarDosisAplicadas(int idNino, int idVacuna);

    /**
     * Verifica si un niño tiene el esquema completo de una vacuna
     * @param idNino ID del niño
     * @param idVacuna ID de la vacuna
     * @return true si el esquema está completo, false en caso contrario
     */
    boolean tieneEsquemaCompleto(int idNino, int idVacuna);

    /**
     * Obtiene niños con esquemas de vacunación incompletos
     * @return Lista de mapas con información de niños y vacunas pendientes
     */
    List<Map<String, Object>> obtenerEsquemasIncompletos();

    /**
     * Actualiza un registro del historial
     * @param historial Registro con los datos actualizados
     * @return true si se actualizó exitosamente, false en caso contrario
     */
    boolean actualizar(HistorialVacunacion historial);

    /**
     * Elimina un registro del historial
     * @param idHistorial ID del registro a eliminar
     * @return true si se eliminó exitosamente, false en caso contrario
     */
    boolean eliminar(int idHistorial);

    /**
     * Obtiene estadísticas de vacunación por período
     * @param fechaInicio Fecha de inicio
     * @param fechaFin Fecha de fin
     * @return Mapa con estadísticas del período
     */
    Map<String, Object> obtenerEstadisticasPorPeriodo(String fechaInicio, String fechaFin);

    /**
     * Obtiene el progreso de vacunación de un niño
     * @param idNino ID del niño
     * @return Mapa con el progreso de cada vacuna
     */
    Map<String, Object> obtenerProgresoVacunacion(int idNino);

    /**
     * Obtiene vacunaciones próximas a vencer
     * @param dias Número de días para considerar próximo
     * @return Lista de vacunaciones próximas
     */
    List<Map<String, Object>> obtenerProximasVacunaciones(int dias);
}
