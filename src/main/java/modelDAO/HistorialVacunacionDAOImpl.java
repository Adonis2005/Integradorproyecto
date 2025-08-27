package modelDAO;

import config.DatabaseConnection;
import interfaces.HistorialVacunacionDAO;
import model.HistorialVacunacion;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class HistorialVacunacionDAOImpl implements HistorialVacunacionDAO {

    @Override
    public boolean registrar(HistorialVacunacion historial) {
        String sql = "INSERT INTO historial_vacunacion (id_nino, id_vacuna, fecha_aplicacion, lote, dosis, observaciones, id_medico) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, historial.getIdNino());
            pstmt.setInt(2, historial.getIdVacuna());
            pstmt.setDate(3, historial.getFechaAplicacion());
            pstmt.setString(4, historial.getLote());
            pstmt.setInt(5, historial.getDosis());
            pstmt.setString(6, historial.getObservaciones());
            pstmt.setInt(7, historial.getIdMedico());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al registrar vacunación: " + e.getMessage());
            return false;
        }
    }

    @Override
    public HistorialVacunacion obtenerPorId(int idHistorial) {
        String sql = "SELECT * FROM historial_vacunacion WHERE id_historial = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idHistorial);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                HistorialVacunacion h = new HistorialVacunacion();
                h.setIdHistorial(rs.getInt("id_historial"));
                h.setIdNino(rs.getInt("id_nino"));
                h.setIdVacuna(rs.getInt("id_vacuna"));
                h.setFechaAplicacion(rs.getDate("fecha_aplicacion"));
                h.setLote(rs.getString("lote"));
                h.setDosis(rs.getInt("dosis"));
                h.setObservaciones(rs.getString("observaciones"));
                h.setIdMedico(rs.getInt("id_medico"));
                return h;
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener historial por ID: " + e.getMessage());
        }

        return null;
    }

    @Override
    public List<HistorialVacunacion> obtenerPorNino(int idNino) {
        List<HistorialVacunacion> historial = new ArrayList<>();
        String sql = "SELECT h.*, v.nombre as nombre_vacuna, u.nombre as nombre_medico " +
                "FROM historial_vacunacion h " +
                "JOIN vacunas v ON h.id_vacuna = v.id_vacuna " +
                "JOIN usuarios u ON h.id_medico = u.id_usuario " +
                "WHERE h.id_nino = ? ORDER BY h.fecha_aplicacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                HistorialVacunacion h = new HistorialVacunacion();
                h.setIdHistorial(rs.getInt("id_historial"));
                h.setIdNino(rs.getInt("id_nino"));
                h.setIdVacuna(rs.getInt("id_vacuna"));
                h.setFechaAplicacion(rs.getDate("fecha_aplicacion"));
                h.setLote(rs.getString("lote"));
                h.setDosis(rs.getInt("dosis"));
                h.setObservaciones(rs.getString("observaciones"));
                h.setIdMedico(rs.getInt("id_medico"));
                historial.add(h);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener historial: " + e.getMessage());
        }

        return historial;
    }

    @Override
    public List<HistorialVacunacion> obtenerPorNinoYVacuna(int idNino, int idVacuna) {
        List<HistorialVacunacion> historial = new ArrayList<>();
        String sql = "SELECT * FROM historial_vacunacion WHERE id_nino = ? AND id_vacuna = ? ORDER BY fecha_aplicacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            pstmt.setInt(2, idVacuna);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                HistorialVacunacion h = new HistorialVacunacion();
                h.setIdHistorial(rs.getInt("id_historial"));
                h.setIdNino(rs.getInt("id_nino"));
                h.setIdVacuna(rs.getInt("id_vacuna"));
                h.setFechaAplicacion(rs.getDate("fecha_aplicacion"));
                h.setLote(rs.getString("lote"));
                h.setDosis(rs.getInt("dosis"));
                h.setObservaciones(rs.getString("observaciones"));
                h.setIdMedico(rs.getInt("id_medico"));
                historial.add(h);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener historial por niño y vacuna: " + e.getMessage());
        }

        return historial;
    }

    @Override
    public List<HistorialVacunacion> obtenerPorMedico(int idMedico) {
        List<HistorialVacunacion> historial = new ArrayList<>();
        String sql = "SELECT h.*, n.nombre as nombre_nino, v.nombre as nombre_vacuna " +
                "FROM historial_vacunacion h " +
                "JOIN ninos n ON h.id_nino = n.id_nino " +
                "JOIN vacunas v ON h.id_vacuna = v.id_vacuna " +
                "WHERE h.id_medico = ? ORDER BY h.fecha_aplicacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idMedico);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                HistorialVacunacion h = new HistorialVacunacion();
                h.setIdHistorial(rs.getInt("id_historial"));
                h.setIdNino(rs.getInt("id_nino"));
                h.setIdVacuna(rs.getInt("id_vacuna"));
                h.setFechaAplicacion(rs.getDate("fecha_aplicacion"));
                h.setLote(rs.getString("lote"));
                h.setDosis(rs.getInt("dosis"));
                h.setObservaciones(rs.getString("observaciones"));
                h.setIdMedico(rs.getInt("id_medico"));
                historial.add(h);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener historial por médico: " + e.getMessage());
        }

        return historial;
    }

    @Override
    public List<HistorialVacunacion> obtenerPorFechas(Date fechaInicio, Date fechaFin) {
        List<HistorialVacunacion> historial = new ArrayList<>();
        String sql = "SELECT h.*, n.nombre as nombre_nino, v.nombre as nombre_vacuna " +
                "FROM historial_vacunacion h " +
                "JOIN ninos n ON h.id_nino = n.id_nino " +
                "JOIN vacunas v ON h.id_vacuna = v.id_vacuna " +
                "WHERE h.fecha_aplicacion BETWEEN ? AND ? ORDER BY h.fecha_aplicacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            // CÓDIGO CORREGIDO
            pstmt.setDate(1, fechaInicio);
            pstmt.setDate(2, fechaFin);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                HistorialVacunacion h = new HistorialVacunacion();
                h.setIdHistorial(rs.getInt("id_historial"));
                h.setIdNino(rs.getInt("id_nino"));
                h.setIdVacuna(rs.getInt("id_vacuna"));
                h.setFechaAplicacion(rs.getDate("fecha_aplicacion"));
                h.setLote(rs.getString("lote"));
                h.setDosis(rs.getInt("dosis"));
                h.setObservaciones(rs.getString("observaciones"));
                h.setIdMedico(rs.getInt("id_medico"));
                historial.add(h);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener historial por fechas: " + e.getMessage());
        }

        return historial;
    }

    @Override
    public HistorialVacunacion obtenerUltimaDosis(int idNino, int idVacuna) {
        String sql = "SELECT * FROM historial_vacunacion WHERE id_nino = ? AND id_vacuna = ? ORDER BY fecha_aplicacion DESC LIMIT 1";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            pstmt.setInt(2, idVacuna);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                HistorialVacunacion h = new HistorialVacunacion();
                h.setIdHistorial(rs.getInt("id_historial"));
                h.setIdNino(rs.getInt("id_nino"));
                h.setIdVacuna(rs.getInt("id_vacuna"));
                h.setFechaAplicacion(rs.getDate("fecha_aplicacion"));
                h.setLote(rs.getString("lote"));
                h.setDosis(rs.getInt("dosis"));
                h.setObservaciones(rs.getString("observaciones"));
                h.setIdMedico(rs.getInt("id_medico"));
                return h;
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener última dosis: " + e.getMessage());
        }

        return null;
    }

    @Override
    public int contarDosisAplicadas(int idNino, int idVacuna) {
        String sql = "SELECT MAX(dosis) FROM historial_vacunacion WHERE id_nino = ? AND id_vacuna = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            pstmt.setInt(2, idVacuna);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            System.err.println("Error al contar dosis aplicadas: " + e.getMessage());
        }

        return 0;
    }

    @Override
    public boolean tieneEsquemaCompleto(int idNino, int idVacuna) {
        String sql = "SELECT v.dosis_totales, COALESCE(MAX(h.dosis), 0) as dosis_aplicadas " +
                "FROM vacunas v " +
                "LEFT JOIN historial_vacunacion h ON v.id_vacuna = h.id_vacuna AND h.id_nino = ? " +
                "WHERE v.id_vacuna = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            pstmt.setInt(2, idVacuna);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                int dosisTotales = rs.getInt("dosis_totales");
                int dosisAplicadas = rs.getInt("dosis_aplicadas");
                return dosisAplicadas >= dosisTotales;
            }

        } catch (SQLException e) {
            System.err.println("Error al verificar esquema completo: " + e.getMessage());
        }

        return false;
    }

    @Override
    public List<Map<String, Object>> obtenerEsquemasIncompletos() {
        List<Map<String, Object>> incompletos = new ArrayList<>();
        String sql = "SELECT n.id_nino, n.nombre, n.apellido, n.cedula, " +
                "COUNT(DISTINCT v.id_vacuna) as vacunas_esperadas, " +
                "COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) as vacunas_completas " +
                "FROM ninos n " +
                "CROSS JOIN vacunas v " +
                "LEFT JOIN historial_vacunacion h ON n.id_nino = h.id_nino AND v.id_vacuna = h.id_vacuna " +
                "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada " +
                "GROUP BY n.id_nino " +
                "HAVING vacunas_completas < vacunas_esperadas " +
                "ORDER BY n.nombre, n.apellido";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> esquema = new HashMap<>();
                esquema.put("id_nino", rs.getInt("id_nino"));
                esquema.put("nombre", rs.getString("nombre"));
                esquema.put("apellido", rs.getString("apellido"));
                esquema.put("cedula", rs.getString("cedula"));
                esquema.put("vacunas_esperadas", rs.getInt("vacunas_esperadas"));
                esquema.put("vacunas_completas", rs.getInt("vacunas_completas"));
                incompletos.add(esquema);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener esquemas incompletos: " + e.getMessage());
        }

        return incompletos;
    }

    @Override
    public boolean actualizar(HistorialVacunacion historial) {
        String sql = "UPDATE historial_vacunacion SET fecha_aplicacion = ?, lote = ?, dosis = ?, observaciones = ? WHERE id_historial = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setDate(1, historial.getFechaAplicacion());
            pstmt.setString(2, historial.getLote());
            pstmt.setInt(3, historial.getDosis());
            pstmt.setString(4, historial.getObservaciones());
            pstmt.setInt(5, historial.getIdHistorial());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al actualizar vacunación: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean eliminar(int idHistorial) {
        String sql = "DELETE FROM historial_vacunacion WHERE id_historial = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idHistorial);
            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al eliminar vacunación: " + e.getMessage());
            return false;
        }
    }

    @Override
    public Map<String, Object> obtenerEstadisticasPorPeriodo(String fechaInicio, String fechaFin) {
        Map<String, Object> estadisticas = new HashMap<>();
        String sql = "SELECT " +
                "COUNT(*) as total_vacunaciones, " +
                "COUNT(DISTINCT id_nino) as ninos_vacunados, " +
                "COUNT(DISTINCT id_vacuna) as tipos_vacunas, " +
                "COUNT(DISTINCT id_medico) as medicos_participantes " +
                "FROM historial_vacunacion " +
                "WHERE fecha_aplicacion BETWEEN ? AND ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, fechaInicio);
            pstmt.setString(2, fechaFin);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                estadisticas.put("total_vacunaciones", rs.getInt("total_vacunaciones"));
                estadisticas.put("ninos_vacunados", rs.getInt("ninos_vacunados"));
                estadisticas.put("tipos_vacunas", rs.getInt("tipos_vacunas"));
                estadisticas.put("medicos_participantes", rs.getInt("medicos_participantes"));
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener estadísticas por período: " + e.getMessage());
        }

        return estadisticas;
    }

    @Override
    public Map<String, Object> obtenerProgresoVacunacion(int idNino) {
        Map<String, Object> progreso = new HashMap<>();
        String sql = "SELECT " +
                "COUNT(DISTINCT v.id_vacuna) as vacunas_esperadas, " +
                "COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) as vacunas_completas, " +
                "COUNT(DISTINCT CASE WHEN h.dosis > 0 AND h.dosis < v.dosis_totales THEN v.id_vacuna END) as vacunas_parciales " +
                "FROM vacunas v " +
                "LEFT JOIN historial_vacunacion h ON v.id_vacuna = h.id_vacuna AND h.id_nino = ? " +
                "JOIN ninos n ON n.id_nino = ? " +
                "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            pstmt.setInt(2, idNino);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                int esperadas = rs.getInt("vacunas_esperadas");
                int completas = rs.getInt("vacunas_completas");
                int parciales = rs.getInt("vacunas_parciales");

                progreso.put("vacunas_esperadas", esperadas);
                progreso.put("vacunas_completas", completas);
                progreso.put("vacunas_parciales", parciales);
                progreso.put("vacunas_pendientes", esperadas - completas - parciales);
                progreso.put("porcentaje_completado", esperadas > 0 ? (completas * 100) / esperadas : 0);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener progreso de vacunación: " + e.getMessage());
        }

        return progreso;
    }

    @Override
    public List<Map<String, Object>> obtenerProximasVacunaciones(int dias) {
        List<Map<String, Object>> proximas = new ArrayList<>();
        String sql = "SELECT n.id_nino, n.nombre, n.apellido, n.cedula, " +
                "v.id_vacuna, v.nombre as nombre_vacuna, v.edad_recomendada, " +
                "DATE_ADD(n.fecha_nacimiento, INTERVAL v.edad_recomendada MONTH) as fecha_recomendada, " +
                "DATEDIFF(DATE_ADD(n.fecha_nacimiento, INTERVAL v.edad_recomendada MONTH), CURDATE()) as dias_hasta_vacuna " +
                "FROM ninos n " +
                "CROSS JOIN vacunas v " +
                "LEFT JOIN historial_vacunacion h ON n.id_nino = h.id_nino AND v.id_vacuna = h.id_vacuna " +
                "WHERE DATEDIFF(DATE_ADD(n.fecha_nacimiento, INTERVAL v.edad_recomendada MONTH), CURDATE()) BETWEEN 0 AND ? " +
                "AND (h.id_historial IS NULL OR h.dosis < v.dosis_totales) " +
                "ORDER BY dias_hasta_vacuna ASC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, dias);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> vacuna = new HashMap<>();
                vacuna.put("id_nino", rs.getInt("id_nino"));
                vacuna.put("nombre", rs.getString("nombre"));
                vacuna.put("apellido", rs.getString("apellido"));
                vacuna.put("cedula", rs.getString("cedula"));
                vacuna.put("id_vacuna", rs.getInt("id_vacuna"));
                vacuna.put("nombre_vacuna", rs.getString("nombre_vacuna"));
                vacuna.put("edad_recomendada", rs.getInt("edad_recomendada"));
                vacuna.put("fecha_recomendada", rs.getDate("fecha_recomendada"));
                vacuna.put("dias_hasta_vacuna", rs.getInt("dias_hasta_vacuna"));
                proximas.add(vacuna);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener próximas vacunaciones: " + e.getMessage());
        }

        return proximas;
    }

    public List<Map<String, Object>> obtenerEsquemaCompletoPorNino(int idNino) {
        List<Map<String, Object>> esquema = new ArrayList<>();
        String sql = "SELECT v.id_vacuna, v.nombre, v.descripcion, v.edad_recomendada, v.dosis_totales, " +
                "COALESCE(MAX(h.dosis), 0) as dosis_aplicadas, " +
                "MAX(h.fecha_aplicacion) as ultima_aplicacion, " +
                "CASE WHEN COALESCE(MAX(h.dosis), 0) >= v.dosis_totales THEN 'COMPLETA' " +
                "     WHEN COALESCE(MAX(h.dosis), 0) > 0 THEN 'PARCIAL' " +
                "     ELSE 'PENDIENTE' END as estado " +
                "FROM vacunas v " +
                "LEFT JOIN historial_vacunacion h ON v.id_vacuna = h.id_vacuna AND h.id_nino = ? " +
                "GROUP BY v.id_vacuna, v.nombre, v.descripcion, v.edad_recomendada, v.dosis_totales " +
                "ORDER BY v.edad_recomendada, v.nombre";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> vacuna = new HashMap<>();
                vacuna.put("id_vacuna", rs.getInt("id_vacuna"));
                vacuna.put("nombre", rs.getString("nombre"));
                vacuna.put("descripcion", rs.getString("descripcion"));
                vacuna.put("edad_recomendada", rs.getInt("edad_recomendada"));
                vacuna.put("dosis_totales", rs.getInt("dosis_totales"));
                vacuna.put("dosis_aplicadas", rs.getInt("dosis_aplicadas"));
                vacuna.put("ultima_aplicacion", rs.getDate("ultima_aplicacion"));
                vacuna.put("estado", rs.getString("estado"));
                esquema.add(vacuna);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener esquema completo: " + e.getMessage());
        }

        return esquema;
    }

    public List<Map<String, Object>> obtenerVacunasPendientesPorNino(int idNino) {
        List<Map<String, Object>> pendientes = new ArrayList<>();
        String sql = "SELECT v.id_vacuna, v.nombre, v.descripcion, v.edad_recomendada, " +
                "(v.dosis_totales - COALESCE(MAX(h.dosis), 0)) as dosis_pendientes " +
                "FROM vacunas v " +
                "LEFT JOIN historial_vacunacion h ON v.id_vacuna = h.id_vacuna AND h.id_nino = ? " +
                "GROUP BY v.id_vacuna, v.nombre, v.descripcion, v.edad_recomendada, v.dosis_totales " +
                "HAVING (v.dosis_totales - COALESCE(MAX(h.dosis), 0)) > 0 " +
                "ORDER BY v.edad_recomendada";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> vacuna = new HashMap<>();
                vacuna.put("id_vacuna", rs.getInt("id_vacuna"));
                vacuna.put("nombre", rs.getString("nombre"));
                vacuna.put("descripcion", rs.getString("descripcion"));
                vacuna.put("edad_recomendada", rs.getInt("edad_recomendada"));
                vacuna.put("dosis_pendientes", rs.getInt("dosis_pendientes"));
                pendientes.add(vacuna);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacunas pendientes: " + e.getMessage());
        }

        return pendientes;
    }

    public int obtenerPorcentajeVacunacion(int idNino) {
        String sql = "SELECT " +
                "COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) as completas, " +
                "COUNT(v.id_vacuna) as total " +
                "FROM vacunas v " +
                "LEFT JOIN historial_vacunacion h ON v.id_vacuna = h.id_vacuna AND h.id_nino = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                int completas = rs.getInt("completas");
                int total = rs.getInt("total");
                return total > 0 ? (completas * 100) / total : 0;
            }

        } catch (SQLException e) {
            System.err.println("Error al calcular porcentaje: " + e.getMessage());
        }

        return 0;
    }
}
