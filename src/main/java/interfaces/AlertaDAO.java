package interfaces;

import model.Alerta;
import java.util.List;
import java.util.Map;

public interface AlertaDAO {

    List<Map<String, Object>> obtenerVacunasPendientes();

    List<Map<String, Object>> obtenerVacunasVencidas();

    List<Map<String, Object>> obtenerEsquemasAtrasados();

    List<Map<String, Object>> obtenerProximasVacunas(int diasAnticipacion);

    boolean marcarAlertaComoLeida(int idAlerta);

    List<Map<String, Object>> obtenerAlertasPorUsuario(int idUsuario, int limite);

    int contarAlertasNoLeidas(int idUsuario);

    /**
     * Crea una nueva alerta en el sistema
     * @param alerta Objeto Alerta con los datos a registrar
     * @return true si se creó exitosamente, false en caso contrario
     */
    boolean crear(Alerta alerta);

    /**
     * Obtiene una alerta por su ID
     * @param idAlerta ID de la alerta
     * @return Alerta encontrada o null si no existe
     */
    Alerta obtenerPorId(int idAlerta);

    /**
     * Obtiene todas las alertas activas de un niño
     * @param idNino ID del niño
     * @return Lista de alertas activas del niño
     */
    List<Alerta> obtenerPorNino(int idNino);

    /**
     * Obtiene todas las alertas activas de un representante
     * @param idRepresentante ID del representante
     * @return Lista de alertas de todos los niños del representante
     */
    List<Alerta> obtenerPorRepresentante(int idRepresentante);

    /**
     * Obtiene alertas por tipo
     * @param tipoAlerta Tipo de alerta (VACUNA_PENDIENTE, VACUNA_ATRASADA, etc.)
     * @return Lista de alertas del tipo especificado
     */
    List<Alerta> obtenerPorTipo(String tipoAlerta);

    /**
     * Obtiene alertas por prioridad
     * @param prioridad Prioridad (CRÍTICA, ALTA, MEDIA, BAJA)
     * @return Lista de alertas con la prioridad especificada
     */
    List<Alerta> obtenerPorPrioridad(String prioridad);

    /**
     * Obtiene alertas por estado
     * @param estado Estado (ACTIVA, RESUELTA, CANCELADA)
     * @return Lista de alertas con el estado especificado
     */
    List<Alerta> obtenerPorEstado(String estado);

    /**
     * Obtiene todas las alertas activas del sistema
     * @return Lista de alertas activas
     */
    List<Alerta> obtenerActivas();

    /**
     * Obtiene alertas críticas activas
     * @return Lista de alertas críticas activas
     */
    List<Alerta> obtenerCriticas();

    /**
     * Obtiene alertas vencidas
     * @return Lista de alertas que han pasado su fecha de vencimiento
     */
    List<Alerta> obtenerVencidas();

    /**
     * Obtiene alertas próximas a vencer
     * @param dias Número de días para considerar próximo
     * @return Lista de alertas que vencen en los próximos días
     */
    List<Alerta> obtenerProximasAVencer(int dias);

    /**
     * Actualiza el estado de una alerta
     * @param idAlerta ID de la alerta
     * @param nuevoEstado Nuevo estado
     * @return true si se actualizó exitosamente, false en caso contrario
     */
    boolean actualizarEstado(int idAlerta, String nuevoEstado);

    /**
     * Marca una alerta como resuelta
     * @param idAlerta ID de la alerta
     * @return true si se marcó como resuelta, false en caso contrario
     */
    boolean marcarComoResuelta(int idAlerta);

    /**
     * Cancela una alerta
     * @param idAlerta ID de la alerta
     * @return true si se canceló, false en caso contrario
     */
    boolean cancelar(int idAlerta);

    /**
     * Elimina una alerta del sistema
     * @param idAlerta ID de la alerta a eliminar
     * @return true si se eliminó exitosamente, false en caso contrario
     */
    boolean eliminar(int idAlerta);

    /**
     * Genera alertas automáticas para vacunas pendientes
     * @return Número de alertas generadas
     */
    int generarAlertasAutomaticas();

    /**
     * Obtiene estadísticas de alertas
     * @return Mapa con estadísticas por tipo, prioridad y estado
     */
    Map<String, Object> obtenerEstadisticas();

    /**
     * Busca alertas por criterio
     * @param criterio Criterio de búsqueda
     * @param valor Valor a buscar
     * @return Lista de alertas que coinciden con el criterio
     */
    List<Alerta> buscar(String criterio, String valor);

    /**
     * Obtiene el conteo de alertas activas por representante
     * @param idRepresentante ID del representante
     * @return Número de alertas activas
     */
    int contarActivasPorRepresentante(int idRepresentante);

    /**
     * Limpia alertas resueltas antiguas
     * @param diasAntiguedad Días de antigüedad para considerar limpieza
     * @return Número de alertas eliminadas
     */
    int limpiarAlertasAntiguas(int diasAntiguedad);
}
