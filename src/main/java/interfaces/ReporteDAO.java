package interfaces;

import java.util.List;
import java.util.Map;

public interface ReporteDAO {

    /**
     * Obtiene datos para el dashboard de estadísticas generales.
     * @return Mapa con métricas principales del sistema.
     */
    Map<String, Object> obtenerEstadisticasGenerales();

    /**
     * Genera un reporte de cobertura vacunal por vacuna.
     * @return Lista con datos de cobertura por vacuna.
     */
    List<Map<String, Object>> obtenerCoberturaVacunal();

    /**
     * Genera un reporte de vacunación por un período de tiempo específico.
     * @param fechaInicio Fecha de inicio del período.
     * @param fechaFin Fecha de fin del período.
     * @return Lista con datos de vacunación por fecha.
     */
    List<Map<String, Object>> obtenerReporteVacunacionPorPeriodo(String fechaInicio, String fechaFin);

    /**
     * Genera un reporte de niños con esquemas de vacunación incompletos o pendientes.
     * @return Lista con datos de niños y el estado de su esquema.
     */
    List<Map<String, Object>> obtenerReporteNinosSinVacunar();

    /**
     * Genera un reporte de las vacunas más aplicadas.
     * @return Lista con el ranking de las vacunas más aplicadas.
     */
    List<Map<String, Object>> obtenerReporteVacunasMasAplicadas();

    /**
     * Genera un reporte de vacunación agrupado por rangos de edad.
     * @return Lista con estadísticas de vacunación por grupo etario.
     */
    List<Map<String, Object>> obtenerReporteEdadesVacunacion();

    /**
     * Exporta datos de reporte a formato CSV.
     * @param datos Lista de datos del reporte.
     * @param nombreArchivo Nombre del archivo a generar.
     * @return Ruta del archivo generado.
     */
    String exportarCSV(List<Map<String, Object>> datos, String nombreArchivo);

    byte[] generarReportePDF(String tipoReporte, Map<String, String> parametros);

    byte[] generarReporteExcel(String tipoReporte, Map<String, String> parametros);

    /**
     * Exporta datos de reporte a formato PDF con opciones de configuración.
     * @param datos Lista de datos del reporte.
     * @param configuracion Mapa de configuración (ej. título, autor, etc.).
     * @param nombreArchivo Nombre del archivo a generar.
     * @return Ruta del archivo generado.
     */
    String exportarPDF(List<Map<String, Object>> datos, Map<String, String> configuracion, String nombreArchivo);

}