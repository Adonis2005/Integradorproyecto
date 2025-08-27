package modelDAO;

import config.DatabaseConnection;
import interfaces.ReporteDAO;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ReporteDAOImpl implements ReporteDAO {

    @Override
    public Map<String, Object> obtenerEstadisticasGenerales() {
        Map<String, Object> estadisticas = new HashMap<>();

        try (Connection conn = DatabaseConnection.getConnection()) {
            // Total de niños registrados
            String sqlNinos = "SELECT COUNT(*) as total_ninos FROM ninos";
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(sqlNinos)) {
                if (rs.next()) {
                    estadisticas.put("total_ninos", rs.getInt("total_ninos"));
                }
            }

            // Total de vacunas aplicadas
            String sqlVacunas = "SELECT COUNT(*) as total_vacunas FROM historial_vacunacion";
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(sqlVacunas)) {
                if (rs.next()) {
                    estadisticas.put("total_vacunas_aplicadas", rs.getInt("total_vacunas"));
                }
            }

            // Vacunas aplicadas hoy
            String sqlHoy = "SELECT COUNT(*) as vacunas_hoy FROM historial_vacunacion WHERE DATE(fecha_aplicacion) = CURDATE()";
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(sqlHoy)) {
                if (rs.next()) {
                    estadisticas.put("vacunas_hoy", rs.getInt("vacunas_hoy"));
                }
            }

            // Cobertura promedio
            String sqlCobertura = "SELECT AVG(porcentaje) as cobertura_promedio FROM (" +
                    "SELECT (COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) * 100.0 / COUNT(DISTINCT v.id_vacuna)) as porcentaje " +
                    "FROM ninos n " +
                    "CROSS JOIN vacunas v " +
                    "LEFT JOIN historial_vacunacion h ON n.id_nino = h.id_nino AND v.id_vacuna = h.id_vacuna " +
                    "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada " +
                    "GROUP BY n.id_nino) as coberturas";
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(sqlCobertura)) {
                if (rs.next()) {
                    estadisticas.put("cobertura_promedio", Math.round(rs.getDouble("cobertura_promedio") * 100.0) / 100.0);
                }
            }

            // Niños con esquema completo
            String sqlCompletos = "SELECT COUNT(*) as esquemas_completos FROM (" +
                    "SELECT n.id_nino " +
                    "FROM ninos n " +
                    "CROSS JOIN vacunas v " +
                    "LEFT JOIN historial_vacunacion h ON n.id_nino = h.id_nino AND v.id_vacuna = h.id_vacuna " +
                    "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada " +
                    "GROUP BY n.id_nino " +
                    "HAVING (COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) * 100.0 / COUNT(DISTINCT v.id_vacuna)) >= 90) as completos";
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery(sqlCompletos)) {
                if (rs.next()) {
                    estadisticas.put("esquemas_completos", rs.getInt("esquemas_completos"));
                }
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener estadísticas generales: " + e.getMessage());
        }

        return estadisticas;
    }

    @Override
    public List<Map<String, Object>> obtenerCoberturaVacunal() {
        List<Map<String, Object>> cobertura = new ArrayList<>();
        String sql = "SELECT v.nombre as vacuna, " +
                "COUNT(DISTINCT n.id_nino) as ninos_elegibles, " +
                "COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN n.id_nino END) as ninos_vacunados, " +
                "ROUND((COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN n.id_nino END) * 100.0 / COUNT(DISTINCT n.id_nino)), 2) as porcentaje_cobertura " +
                "FROM vacunas v " +
                "CROSS JOIN ninos n " +
                "LEFT JOIN historial_vacunacion h ON v.id_vacuna = h.id_vacuna AND n.id_nino = h.id_nino " +
                "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada " +
                "GROUP BY v.id_vacuna, v.nombre " +
                "ORDER BY porcentaje_cobertura DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> registro = new HashMap<>();
                registro.put("vacuna", rs.getString("vacuna"));
                registro.put("ninos_elegibles", rs.getInt("ninos_elegibles"));
                registro.put("ninos_vacunados", rs.getInt("ninos_vacunados"));
                registro.put("porcentaje_cobertura", rs.getDouble("porcentaje_cobertura"));
                cobertura.add(registro);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener cobertura vacunal: " + e.getMessage());
        }

        return cobertura;
    }

    @Override
    public List<Map<String, Object>> obtenerReporteVacunacionPorPeriodo(String fechaInicio, String fechaFin) {
        List<Map<String, Object>> reporte = new ArrayList<>();
        String sql = "SELECT DATE(h.fecha_aplicacion) as fecha, " +
                "v.nombre as vacuna, " +
                "COUNT(*) as cantidad_aplicada, " +
                "COUNT(DISTINCT h.id_nino) as ninos_diferentes " +
                "FROM historial_vacunacion h " +
                "JOIN vacunas v ON h.id_vacuna = v.id_vacuna " +
                "WHERE h.fecha_aplicacion BETWEEN ? AND ? " +
                "GROUP BY DATE(h.fecha_aplicacion), v.id_vacuna, v.nombre " +
                "ORDER BY fecha DESC, cantidad_aplicada DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, fechaInicio);
            pstmt.setString(2, fechaFin);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> registro = new HashMap<>();
                registro.put("fecha", rs.getDate("fecha"));
                registro.put("vacuna", rs.getString("vacuna"));
                registro.put("cantidad_aplicada", rs.getInt("cantidad_aplicada"));
                registro.put("ninos_diferentes", rs.getInt("ninos_diferentes"));
                reporte.add(registro);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener reporte por período: " + e.getMessage());
        }

        return reporte;
    }

    @Override
    public List<Map<String, Object>> obtenerReporteNinosSinVacunar() {
        List<Map<String, Object>> reporte = new ArrayList<>();
        String sql = "SELECT n.id_nino, n.nombre, n.apellido, n.cedula, n.fecha_nacimiento, " +
                "TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) as edad_meses, " +
                "COUNT(DISTINCT v.id_vacuna) as vacunas_esperadas, " +
                "COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) as vacunas_completas, " +
                "ROUND((COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) * 100.0 / COUNT(DISTINCT v.id_vacuna)), 2) as porcentaje_completado " +
                "FROM ninos n " +
                "CROSS JOIN vacunas v " +
                "LEFT JOIN historial_vacunacion h ON n.id_nino = h.id_nino AND v.id_vacuna = h.id_vacuna " +
                "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada " +
                "GROUP BY n.id_nino " +
                "HAVING porcentaje_completado < 50 " +
                "ORDER BY porcentaje_completado ASC, edad_meses DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> registro = new HashMap<>();
                registro.put("id_nino", rs.getInt("id_nino"));
                registro.put("nombre_completo", rs.getString("nombre") + " " + rs.getString("apellido"));
                registro.put("cedula", rs.getString("cedula"));
                registro.put("fecha_nacimiento", rs.getDate("fecha_nacimiento"));
                registro.put("edad_meses", rs.getInt("edad_meses"));
                registro.put("vacunas_esperadas", rs.getInt("vacunas_esperadas"));
                registro.put("vacunas_completas", rs.getInt("vacunas_completas"));
                registro.put("porcentaje_completado", rs.getDouble("porcentaje_completado"));
                reporte.add(registro);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener niños sin vacunar: " + e.getMessage());
        }

        return reporte;
    }

    @Override
    public List<Map<String, Object>> obtenerReporteVacunasMasAplicadas() {
        List<Map<String, Object>> reporte = new ArrayList<>();
        String sql = "SELECT v.nombre as vacuna, v.descripcion, " +
                "COUNT(h.id_historial) as total_aplicaciones, " +
                "COUNT(DISTINCT h.id_nino) as ninos_diferentes, " +
                "AVG(h.dosis) as dosis_promedio, " +
                "MIN(h.fecha_aplicacion) as primera_aplicacion, " +
                "MAX(h.fecha_aplicacion) as ultima_aplicacion " +
                "FROM vacunas v " +
                "JOIN historial_vacunacion h ON v.id_vacuna = h.id_vacuna " +
                "GROUP BY v.id_vacuna, v.nombre, v.descripcion " +
                "ORDER BY total_aplicaciones DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> registro = new HashMap<>();
                registro.put("vacuna", rs.getString("vacuna"));
                registro.put("descripcion", rs.getString("descripcion"));
                registro.put("total_aplicaciones", rs.getInt("total_aplicaciones"));
                registro.put("ninos_diferentes", rs.getInt("ninos_diferentes"));
                registro.put("dosis_promedio", Math.round(rs.getDouble("dosis_promedio") * 100.0) / 100.0);
                registro.put("primera_aplicacion", rs.getDate("primera_aplicacion"));
                registro.put("ultima_aplicacion", rs.getDate("ultima_aplicacion"));
                reporte.add(registro);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacunas más aplicadas: " + e.getMessage());
        }

        return reporte;
    }

    @Override
    public List<Map<String, Object>> obtenerReporteEdadesVacunacion() {
        List<Map<String, Object>> reporte = new ArrayList<>();
        String sql = "SELECT " +
                "CASE " +
                "    WHEN TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, h.fecha_aplicacion) < 6 THEN '0-5 meses' " +
                "    WHEN TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, h.fecha_aplicacion) < 12 THEN '6-11 meses' " +
                "    WHEN TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, h.fecha_aplicacion) < 24 THEN '12-23 meses' " +
                "    WHEN TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, h.fecha_aplicacion) < 60 THEN '24-59 meses' " +
                "    ELSE '60+ meses' " +
                "END as rango_edad, " +
                "COUNT(*) as total_vacunas, " +
                "COUNT(DISTINCT h.id_nino) as ninos_diferentes, " +
                "COUNT(DISTINCT h.id_vacuna) as tipos_vacuna " +
                "FROM historial_vacunacion h " +
                "JOIN ninos n ON h.id_nino = n.id_nino " +
                "GROUP BY rango_edad " +
                "ORDER BY " +
                "CASE rango_edad " +
                "    WHEN '0-5 meses' THEN 1 " +
                "    WHEN '6-11 meses' THEN 2 " +
                "    WHEN '12-23 meses' THEN 3 " +
                "    WHEN '24-59 meses' THEN 4 " +
                "    ELSE 5 " +
                "END";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> registro = new HashMap<>();
                registro.put("rango_edad", rs.getString("rango_edad"));
                registro.put("total_vacunas", rs.getInt("total_vacunas"));
                registro.put("ninos_diferentes", rs.getInt("ninos_diferentes"));
                registro.put("tipos_vacuna", rs.getInt("tipos_vacuna"));
                reporte.add(registro);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener reporte por edades: " + e.getMessage());
        }

        return reporte;
    }
    @Override
    public String exportarCSV(List<Map<String, Object>> datos, String nombreArchivo) {
        try {
            StringBuilder contenido = new StringBuilder();
            contenido.append("=== REPORTE CSV ===\n");
            contenido.append("Archivo: ").append(nombreArchivo).append("\n");
            contenido.append("Fecha: ").append(new java.util.Date()).append("\n\n");

            // Si hay datos, generar las cabeceras
            if (datos != null && !datos.isEmpty()) {
                // Cabecera (keys del primer registro)
                Map<String, Object> primeraFila = datos.get(0);
                for (String key : primeraFila.keySet()) {
                    contenido.append(key).append(";");
                }
                contenido.append("\n");

                // Filas
                for (Map<String, Object> fila : datos) {
                    for (Object value : fila.values()) {
                        contenido.append(value != null ? value.toString() : "").append(";");
                    }
                    contenido.append("\n");
                }
            }

            // En una implementación real, aquí se escribiría el archivo CSV en disco
            String rutaArchivo = "/reportes/" + nombreArchivo + ".csv";
            System.out.println("CSV generado (simulado): " + rutaArchivo);
            System.out.println("Contenido:\n" + contenido.toString());

            return rutaArchivo;

        } catch (Exception e) {
            System.err.println("Error al exportar CSV: " + e.getMessage());
            return null;
        }
    }

    @Override
    public byte[] generarReportePDF(String tipoReporte, Map<String, String> parametros) {
        // Implementación básica - en un proyecto real usarías librerías como iText o JasperReports
        String contenido = "Reporte PDF - " + tipoReporte + "\n";
        contenido += "Parámetros: " + parametros.toString() + "\n";
        contenido += "Generado el: " + new java.util.Date() + "\n";

        return contenido.getBytes();
    }

    @Override
    public byte[] generarReporteExcel(String tipoReporte, Map<String, String> parametros) {
        // Implementación básica - en un proyecto real usarías Apache POI
        String contenido = "Reporte Excel - " + tipoReporte + "\n";
        contenido += "Parámetros: " + parametros.toString() + "\n";
        contenido += "Generado el: " + new java.util.Date() + "\n";

        return contenido.getBytes();
    }


    @Override
    public String exportarPDF(List<Map<String, Object>> datos, Map<String, String> configuracion, String nombreArchivo) {
        try {
            // Implementación básica de exportación PDF
            StringBuilder contenido = new StringBuilder();
            contenido.append("=== REPORTE PDF ===\n");
            contenido.append("Archivo: ").append(nombreArchivo).append("\n");
            contenido.append("Fecha: ").append(new java.util.Date()).append("\n\n");

            // Agregar configuración
            if (configuracion != null && !configuracion.isEmpty()) {
                contenido.append("=== CONFIGURACIÓN ===\n");
                for (Map.Entry<String, String> entry : configuracion.entrySet()) {
                    contenido.append(entry.getKey()).append(": ").append(entry.getValue()).append("\n");
                }
                contenido.append("\n");
            }

            // Agregar datos
            if (datos != null && !datos.isEmpty()) {
                contenido.append("=== DATOS ===\n");
                for (int i = 0; i < datos.size(); i++) {
                    Map<String, Object> fila = datos.get(i);
                    contenido.append("Registro ").append(i + 1).append(":\n");
                    for (Map.Entry<String, Object> entry : fila.entrySet()) {
                        contenido.append("  ").append(entry.getKey()).append(": ").append(entry.getValue()).append("\n");
                    }
                    contenido.append("\n");
                }
            }

            // En una implementación real, aquí se generaría el PDF usando iText o similar
            // Por ahora retornamos la ruta simulada
            String rutaArchivo = "/reportes/" + nombreArchivo + ".pdf";
            System.out.println("PDF generado (simulado): " + rutaArchivo);
            System.out.println("Contenido:\n" + contenido.toString());

            return rutaArchivo;

        } catch (Exception e) {
            System.err.println("Error al exportar PDF: " + e.getMessage());
            return null;
        }
    }
}