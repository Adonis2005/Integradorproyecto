package modelDAO;

import config.DatabaseConnection;
import interfaces.AlertaDAO;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import model.Alerta;

public class AlertaDAOImpl implements AlertaDAO {

    @Override
    public List<Map<String, Object>> obtenerVacunasPendientes() {
        List<Map<String, Object>> pendientes = new ArrayList<>();
        String sql = "SELECT n.id_nino, n.nombre, n.apellido, n.cedula, " +
                "v.id_vacuna, v.nombre as nombre_vacuna, v.edad_recomendada, " +
                "TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) as edad_actual, " +
                "(v.dosis_totales - COALESCE(MAX(h.dosis), 0)) as dosis_pendientes, " +
                "CASE WHEN TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) > v.edad_recomendada + 6 " +
                "     THEN 'CRITICA' " +
                "     WHEN TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) > v.edad_recomendada + 2 " +
                "     THEN 'ALTA' " +
                "     ELSE 'MEDIA' END as prioridad " +
                "FROM ninos n " +
                "CROSS JOIN vacunas v " +
                "LEFT JOIN historial_vacunacion h ON n.id_nino = h.id_nino AND v.id_vacuna = h.id_vacuna " +
                "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada " +
                "GROUP BY n.id_nino, v.id_vacuna " +
                "HAVING dosis_pendientes > 0 " +
                "ORDER BY prioridad DESC, edad_actual DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> alerta = new HashMap<>();
                alerta.put("id_nino", rs.getInt("id_nino"));
                alerta.put("nombre_nino", rs.getString("nombre") + " " + rs.getString("apellido"));
                alerta.put("cedula", rs.getString("cedula"));
                alerta.put("id_vacuna", rs.getInt("id_vacuna"));
                alerta.put("nombre_vacuna", rs.getString("nombre_vacuna"));
                alerta.put("edad_recomendada", rs.getInt("edad_recomendada"));
                alerta.put("edad_actual", rs.getInt("edad_actual"));
                alerta.put("dosis_pendientes", rs.getInt("dosis_pendientes"));
                alerta.put("prioridad", rs.getString("prioridad"));
                alerta.put("tipo", "VACUNA_PENDIENTE");
                pendientes.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacunas pendientes: " + e.getMessage());
        }

        return pendientes;
    }

    @Override
    public List<Map<String, Object>> obtenerVacunasVencidas() {
        List<Map<String, Object>> vencidas = new ArrayList<>();
        String sql = "SELECT n.id_nino, n.nombre, n.apellido, n.cedula, " +
                "v.id_vacuna, v.nombre as nombre_vacuna, v.edad_recomendada, " +
                "TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) as edad_actual, " +
                "(TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) - v.edad_recomendada) as meses_vencida " +
                "FROM ninos n " +
                "CROSS JOIN vacunas v " +
                "LEFT JOIN historial_vacunacion h ON n.id_nino = h.id_nino AND v.id_vacuna = h.id_vacuna " +
                "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) > v.edad_recomendada + 6 " +
                "AND (h.id_historial IS NULL OR h.dosis < v.dosis_totales) " +
                "ORDER BY meses_vencida DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> alerta = new HashMap<>();
                alerta.put("id_nino", rs.getInt("id_nino"));
                alerta.put("nombre_nino", rs.getString("nombre") + " " + rs.getString("apellido"));
                alerta.put("cedula", rs.getString("cedula"));
                alerta.put("id_vacuna", rs.getInt("id_vacuna"));
                alerta.put("nombre_vacuna", rs.getString("nombre_vacuna"));
                alerta.put("edad_recomendada", rs.getInt("edad_recomendada"));
                alerta.put("edad_actual", rs.getInt("edad_actual"));
                alerta.put("meses_vencida", rs.getInt("meses_vencida"));
                alerta.put("prioridad", "CRITICA");
                alerta.put("tipo", "VACUNA_VENCIDA");
                vencidas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacunas vencidas: " + e.getMessage());
        }

        return vencidas;
    }

    @Override
    public List<Map<String, Object>> obtenerEsquemasAtrasados() {
        List<Map<String, Object>> atrasados = new ArrayList<>();
        String sql = "SELECT n.id_nino, n.nombre, n.apellido, n.cedula, " +
                "TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) as edad_actual, " +
                "COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) as vacunas_completas, " +
                "COUNT(DISTINCT v.id_vacuna) as vacunas_esperadas, " +
                "ROUND((COUNT(DISTINCT CASE WHEN h.dosis >= v.dosis_totales THEN v.id_vacuna END) * 100.0 / COUNT(DISTINCT v.id_vacuna)), 2) as porcentaje_completado " +
                "FROM ninos n " +
                "CROSS JOIN vacunas v " +
                "LEFT JOIN historial_vacunacion h ON n.id_nino = h.id_nino AND v.id_vacuna = h.id_vacuna " +
                "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada " +
                "GROUP BY n.id_nino " +
                "HAVING porcentaje_completado < 70 " +
                "ORDER BY porcentaje_completado ASC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> alerta = new HashMap<>();
                alerta.put("id_nino", rs.getInt("id_nino"));
                alerta.put("nombre_nino", rs.getString("nombre") + " " + rs.getString("apellido"));
                alerta.put("cedula", rs.getString("cedula"));
                alerta.put("edad_actual", rs.getInt("edad_actual"));
                alerta.put("vacunas_completas", rs.getInt("vacunas_completas"));
                alerta.put("vacunas_esperadas", rs.getInt("vacunas_esperadas"));
                alerta.put("porcentaje_completado", rs.getDouble("porcentaje_completado"));

                double porcentaje = rs.getDouble("porcentaje_completado");
                String prioridad = porcentaje < 30 ? "CRITICA" : porcentaje < 50 ? "ALTA" : "MEDIA";
                alerta.put("prioridad", prioridad);
                alerta.put("tipo", "ESQUEMA_ATRASADO");
                atrasados.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener esquemas atrasados: " + e.getMessage());
        }

        return atrasados;
    }

    @Override
    public List<Map<String, Object>> obtenerProximasVacunas(int diasAnticipacion) {
        List<Map<String, Object>> proximas = new ArrayList<>();
        String sql = "SELECT n.id_nino, n.nombre, n.apellido, n.cedula, " +
                "v.id_vacuna, v.nombre as nombre_vacuna, v.edad_recomendada, " +
                "TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) as edad_actual, " +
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

            pstmt.setInt(1, diasAnticipacion);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> alerta = new HashMap<>();
                alerta.put("id_nino", rs.getInt("id_nino"));
                alerta.put("nombre_nino", rs.getString("nombre") + " " + rs.getString("apellido"));
                alerta.put("cedula", rs.getString("cedula"));
                alerta.put("id_vacuna", rs.getInt("id_vacuna"));
                alerta.put("nombre_vacuna", rs.getString("nombre_vacuna"));
                alerta.put("edad_recomendada", rs.getInt("edad_recomendada"));
                alerta.put("edad_actual", rs.getInt("edad_actual"));
                alerta.put("fecha_recomendada", rs.getDate("fecha_recomendada"));
                alerta.put("dias_hasta_vacuna", rs.getInt("dias_hasta_vacuna"));
                alerta.put("prioridad", "MEDIA");
                alerta.put("tipo", "PROXIMA_VACUNA");
                proximas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener próximas vacunas: " + e.getMessage());
        }

        return proximas;
    }

    @Override
    public boolean marcarAlertaComoLeida(int idAlerta) {
        boolean result;
        String sql = "UPDATE alertas SET leida = true WHERE id_alerta = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idAlerta);
            result = pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al marcar alerta como leída: " + e.getMessage());
            result = false;
        }
        return result;
    }

    @Override
    public List<Map<String, Object>> obtenerAlertasPorUsuario(int idUsuario, int limite) {
        List<Map<String, Object>> alertas = new ArrayList<>();

        // Combinar todos los tipos de alertas
        alertas.addAll(obtenerVacunasPendientes());
        alertas.addAll(obtenerVacunasVencidas());
        alertas.addAll(obtenerEsquemasAtrasados());
        alertas.addAll(obtenerProximasVacunas(30));

        // Ordenar por prioridad y limitar
        alertas.sort((a, b) -> {
            String prioridadA = (String) a.get("prioridad");
            String prioridadB = (String) b.get("prioridad");

            int valorA = "CRITICA".equals(prioridadA) ? 3 : "ALTA".equals(prioridadA) ? 2 : 1;
            int valorB = "CRITICA".equals(prioridadB) ? 3 : "ALTA".equals(prioridadB) ? 2 : 1;

            return Integer.compare(valorB, valorA);
        });

        return alertas.subList(0, Math.min(limite, alertas.size()));
    }

    @Override
    public int contarAlertasNoLeidas(int idUsuario) {
        // Para simplificar, contamos todas las alertas activas
        List<Map<String, Object>> todasAlertas = obtenerAlertasPorUsuario(idUsuario, 1000);
        return todasAlertas.size();
    }

    @Override
    public boolean crear(Alerta alerta) {
        String sql = "INSERT INTO alertas (id_nino, tipo_alerta, mensaje, prioridad, estado, fecha_creacion) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, alerta.getIdNino());
            pstmt.setString(2, alerta.getTipoAlerta());
            pstmt.setString(3, alerta.getMensaje());
            pstmt.setString(4, alerta.getPrioridad());
            pstmt.setString(5, alerta.getEstado());
            pstmt.setTimestamp(6, alerta.getFechaCreacion());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al crear alerta: " + e.getMessage());
            return false;
        }
    }

    @Override
    public Alerta obtenerPorId(int idAlerta) {
        String sql = "SELECT * FROM alertas WHERE id_alerta = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idAlerta);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                return alerta;
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener alerta por ID: " + e.getMessage());
        }

        return null;
    }

    @Override
    public List<Alerta> obtenerPorNino(int idNino) {
        List<Alerta> alertas = new ArrayList<>();
        String sql = "SELECT * FROM alertas WHERE id_nino = ? AND estado = 'ACTIVA' ORDER BY fecha_creacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                alertas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener alertas por niño: " + e.getMessage());
        }

        return alertas;
    }

    @Override
    public List<Alerta> obtenerPorRepresentante(int idRepresentante) {
        List<Alerta> alertas = new ArrayList<>();
        String sql = "SELECT a.* FROM alertas a " +
                "JOIN ninos n ON a.id_nino = n.id_nino " +
                "WHERE n.id_representante = ? AND a.estado = 'ACTIVA' " +
                "ORDER BY a.fecha_creacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idRepresentante);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                alertas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener alertas por representante: " + e.getMessage());
        }

        return alertas;
    }

    @Override
    public List<Alerta> obtenerPorTipo(String tipoAlerta) {
        List<Alerta> alertas = new ArrayList<>();
        String sql = "SELECT * FROM alertas WHERE tipo_alerta = ? AND estado = 'ACTIVA' ORDER BY fecha_creacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, tipoAlerta);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                alertas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener alertas por tipo: " + e.getMessage());
        }

        return alertas;
    }

    @Override
    public List<Alerta> obtenerPorPrioridad(String prioridad) {
        List<Alerta> alertas = new ArrayList<>();
        String sql = "SELECT * FROM alertas WHERE prioridad = ? AND estado = 'ACTIVA' ORDER BY fecha_creacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, prioridad);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                alertas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener alertas por prioridad: " + e.getMessage());
        }

        return alertas;
    }

    @Override
    public List<Alerta> obtenerPorEstado(String estado) {
        List<Alerta> alertas = new ArrayList<>();
        String sql = "SELECT * FROM alertas WHERE estado = ? ORDER BY fecha_creacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, estado);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                alertas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener alertas por estado: " + e.getMessage());
        }

        return alertas;
    }

    @Override
    public List<Alerta> obtenerActivas() {
        return obtenerPorEstado("ACTIVA");
    }

    @Override
    public List<Alerta> obtenerCriticas() {
        return obtenerPorPrioridad("CRITICA");
    }

    @Override
    public List<Alerta> obtenerVencidas() {
        List<Alerta> alertas = new ArrayList<>();
        String sql = "SELECT * FROM alertas WHERE fecha_vencimiento < NOW() AND estado = 'ACTIVA' ORDER BY fecha_creacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                alertas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener alertas vencidas: " + e.getMessage());
        }

        return alertas;
    }

    @Override
    public List<Alerta> obtenerProximasAVencer(int dias) {
        List<Alerta> alertas = new ArrayList<>();
        String sql = "SELECT * FROM alertas WHERE fecha_vencimiento BETWEEN NOW() AND DATE_ADD(NOW(), INTERVAL ? DAY) AND estado = 'ACTIVA' ORDER BY fecha_vencimiento ASC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, dias);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                alertas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener alertas próximas a vencer: " + e.getMessage());
        }

        return alertas;
    }

    @Override
    public boolean actualizarEstado(int idAlerta, String nuevoEstado) {
        String sql = "UPDATE alertas SET estado = ? WHERE id_alerta = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, nuevoEstado);
            pstmt.setInt(2, idAlerta);
            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al actualizar estado de alerta: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean marcarComoResuelta(int idAlerta) {
        return actualizarEstado(idAlerta, "RESUELTA");
    }

    @Override
    public boolean cancelar(int idAlerta) {
        return actualizarEstado(idAlerta, "CANCELADA");
    }

    @Override
    public boolean eliminar(int idAlerta) {
        String sql = "DELETE FROM alertas WHERE id_alerta = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idAlerta);
            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al eliminar alerta: " + e.getMessage());
            return false;
        }
    }

    @Override
    public int generarAlertasAutomaticas() {
        // This would generate automatic alerts based on vaccination schedules
        // For now, return 0 as a placeholder
        return 0;
    }

    @Override
    public Map<String, Object> obtenerEstadisticas() {
        Map<String, Object> estadisticas = new HashMap<>();
        String sql = "SELECT estado, COUNT(*) as cantidad FROM alertas GROUP BY estado";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                estadisticas.put(rs.getString("estado"), rs.getInt("cantidad"));
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener estadísticas de alertas: " + e.getMessage());
        }

        return estadisticas;
    }

    @Override
    public List<Alerta> buscar(String criterio, String valor) {
        List<Alerta> alertas = new ArrayList<>();
        String sql = "SELECT * FROM alertas WHERE " + criterio + " LIKE ? ORDER BY fecha_creacion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, "%" + valor + "%");
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Alerta alerta = new Alerta();
                alerta.setIdAlerta(rs.getInt("id_alerta"));
                alerta.setIdNino(rs.getInt("id_nino"));
                alerta.setTipoAlerta(rs.getString("tipo_alerta"));
                alerta.setMensaje(rs.getString("mensaje"));
                alerta.setPrioridad(rs.getString("prioridad"));
                alerta.setEstado(rs.getString("estado"));
                alerta.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                alertas.add(alerta);
            }

        } catch (SQLException e) {
            System.err.println("Error al buscar alertas: " + e.getMessage());
        }

        return alertas;
    }

    @Override
    public int contarActivasPorRepresentante(int idRepresentante) {
        String sql = "SELECT COUNT(*) FROM alertas a " +
                "JOIN ninos n ON a.id_nino = n.id_nino " +
                "WHERE n.id_representante = ? AND a.estado = 'ACTIVA'";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idRepresentante);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            System.err.println("Error al contar alertas activas por representante: " + e.getMessage());
        }

        return 0;
    }

    @Override
    public int limpiarAlertasAntiguas(int diasAntiguedad) {
        String sql = "DELETE FROM alertas WHERE estado = 'RESUELTA' AND fecha_creacion < DATE_SUB(NOW(), INTERVAL ? DAY)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, diasAntiguedad);
            return pstmt.executeUpdate();

        } catch (SQLException e) {
            System.err.println("Error al limpiar alertas antiguas: " + e.getMessage());
            return 0;
        }
    }
}
