package interfaces;

import model.Auditoria;
import java.util.List;
import java.util.Map;

public interface AuditoriaDAO {

    /**
     * Registra una nueva acción en el sistema de auditoría
     * @param auditoria Objeto con los datos de la auditoría
     * @return true si se registró exitosamente, false en caso contrario
     */
    boolean registrarAccion(Auditoria auditoria);

    /**
     * Obtiene las auditorías realizadas por un usuario específico
     * @param idUsuario ID del usuario
     * @param limite Número máximo de registros a retornar
     * @return Lista de auditorías del usuario
     */
    List<Auditoria> obtenerAuditoriasPorUsuario(int idUsuario, int limite);

    /**
     * Obtiene las auditorías realizadas en un rango de fechas
     * @param fechaInicio Fecha de inicio (formato YYYY-MM-DD)
     * @param fechaFin Fecha de fin (formato YYYY-MM-DD)
     * @return Lista de auditorías en el período
     */
    List<Auditoria> obtenerAuditoriasPorFecha(String fechaInicio, String fechaFin);

    /**
     * Obtiene las auditorías realizadas sobre una tabla específica
     * @param tabla Nombre de la tabla
     * @param limite Número máximo de registros a retornar
     * @return Lista de auditorías de la tabla
     */
    List<Auditoria> obtenerAuditoriasPorTabla(String tabla, int limite);

    /**
     * Obtiene estadísticas generales del sistema de auditoría
     * @return Lista de mapas con estadísticas por acción y tabla
     */
    List<Map<String, Object>> obtenerEstadisticasAuditoria();

    /**
     * Busca auditorías según criterios específicos
     * @param criterio Criterio de búsqueda (accion, tabla, usuario, ip)
     * @param valor Valor a buscar
     * @param limite Número máximo de registros a retornar
     * @return Lista de auditorías que coinciden con el criterio
     */
    List<Auditoria> buscarAuditorias(String criterio, String valor, int limite);

    /**
     * Elimina auditorías antiguas del sistema
     * @param diasAntiguedad Número de días de antigüedad para considerar eliminación
     * @return true si se eliminaron registros exitosamente
     */
    boolean limpiarAuditoriasAntiguas(int diasAntiguedad);
}
