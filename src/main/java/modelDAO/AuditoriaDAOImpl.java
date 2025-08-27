package modelDAO;

import config.DatabaseConnection;
import interfaces.AuditoriaDAO;
import model.Auditoria;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AuditoriaDAOImpl implements AuditoriaDAO {

    @Override
    public boolean registrarAccion(Auditoria auditoria) {
        String sql = "INSERT INTO auditoria (id_usuario, accion, tabla, registro_id, valores_anteriores, valores_nuevos, direccion_ip, user_agent) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, auditoria.getIdUsuario());
            pstmt.setString(2, auditoria.getAccion());
            pstmt.setString(3, auditoria.getTabla());
            pstmt.setString(4, auditoria.getRegistroId());
            pstmt.setString(5, auditoria.getValoresAnteriores());
            pstmt.setString(6, auditoria.getValoresNuevos());
            pstmt.setString(7, auditoria.getDireccionIP());
            pstmt.setString(8, auditoria.getUserAgent());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al registrar auditoría: " + e.getMessage());
            return false;
        }
    }

    @Override
    public List<Auditoria> obtenerAuditoriasPorUsuario(int idUsuario, int limite) {
        List<Auditoria> auditorias = new ArrayList<>();
        String sql = "SELECT a.*, u.nombre, u.apellido FROM auditoria a " +
                "JOIN usuarios u ON a.id_usuario = u.id_usuario " +
                "WHERE a.id_usuario = ? " +
                "ORDER BY a.fecha_accion DESC LIMIT ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idUsuario);
            pstmt.setInt(2, limite);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Auditoria auditoria = new Auditoria();
                auditoria.setIdAuditoria(rs.getInt("id_auditoria"));
                auditoria.setIdUsuario(rs.getInt("id_usuario"));
                auditoria.setAccion(rs.getString("accion"));
                auditoria.setTabla(rs.getString("tabla"));
                auditoria.setRegistroId(rs.getString("registro_id"));
                auditoria.setValoresAnteriores(rs.getString("valores_anteriores"));
                auditoria.setValoresNuevos(rs.getString("valores_nuevos"));
                auditoria.setDireccionIP(rs.getString("direccion_ip"));
                auditoria.setUserAgent(rs.getString("user_agent"));
                auditoria.setFechaAccion(rs.getTimestamp("fecha_accion"));
                auditorias.add(auditoria);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener auditorías por usuario: " + e.getMessage());
        }

        return auditorias;
    }

    @Override
    public List<Auditoria> obtenerAuditoriasPorFecha(String fechaInicio, String fechaFin) {
        List<Auditoria> auditorias = new ArrayList<>();
        String sql = "SELECT a.*, u.nombre, u.apellido FROM auditoria a " +
                "JOIN usuarios u ON a.id_usuario = u.id_usuario " +
                "WHERE DATE(a.fecha_accion) BETWEEN ? AND ? " +
                "ORDER BY a.fecha_accion DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, fechaInicio);
            pstmt.setString(2, fechaFin);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Auditoria auditoria = new Auditoria();
                auditoria.setIdAuditoria(rs.getInt("id_auditoria"));
                auditoria.setIdUsuario(rs.getInt("id_usuario"));
                auditoria.setAccion(rs.getString("accion"));
                auditoria.setTabla(rs.getString("tabla"));
                auditoria.setRegistroId(rs.getString("registro_id"));
                auditoria.setValoresAnteriores(rs.getString("valores_anteriores"));
                auditoria.setValoresNuevos(rs.getString("valores_nuevos"));
                auditoria.setDireccionIP(rs.getString("direccion_ip"));
                auditoria.setUserAgent(rs.getString("user_agent"));
                auditoria.setFechaAccion(rs.getTimestamp("fecha_accion"));
                auditorias.add(auditoria);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener auditorías por fecha: " + e.getMessage());
        }

        return auditorias;
    }

    @Override
    public List<Auditoria> obtenerAuditoriasPorTabla(String tabla, int limite) {
        List<Auditoria> auditorias = new ArrayList<>();
        String sql = "SELECT a.*, u.nombre, u.apellido FROM auditoria a " +
                "JOIN usuarios u ON a.id_usuario = u.id_usuario " +
                "WHERE a.tabla = ? " +
                "ORDER BY a.fecha_accion DESC LIMIT ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, tabla);
            pstmt.setInt(2, limite);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Auditoria auditoria = new Auditoria();
                auditoria.setIdAuditoria(rs.getInt("id_auditoria"));
                auditoria.setIdUsuario(rs.getInt("id_usuario"));
                auditoria.setAccion(rs.getString("accion"));
                auditoria.setTabla(rs.getString("tabla"));
                auditoria.setRegistroId(rs.getString("registro_id"));
                auditoria.setValoresAnteriores(rs.getString("valores_anteriores"));
                auditoria.setValoresNuevos(rs.getString("valores_nuevos"));
                auditoria.setDireccionIP(rs.getString("direccion_ip"));
                auditoria.setUserAgent(rs.getString("user_agent"));
                auditoria.setFechaAccion(rs.getTimestamp("fecha_accion"));
                auditorias.add(auditoria);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener auditorías por tabla: " + e.getMessage());
        }

        return auditorias;
    }

    @Override
    public List<Map<String, Object>> obtenerEstadisticasAuditoria() {
        List<Map<String, Object>> estadisticas = new ArrayList<>();

        // Estadísticas por acción
        String sqlAcciones = "SELECT accion, COUNT(*) as total FROM auditoria GROUP BY accion ORDER BY total DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sqlAcciones)) {

            while (rs.next()) {
                Map<String, Object> stat = new HashMap<>();
                stat.put("tipo", "accion");
                stat.put("nombre", rs.getString("accion"));
                stat.put("total", rs.getInt("total"));
                estadisticas.add(stat);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener estadísticas de auditoría: " + e.getMessage());
        }

        // Estadísticas por tabla
        String sqlTablas = "SELECT tabla, COUNT(*) as total FROM auditoria GROUP BY tabla ORDER BY total DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sqlTablas)) {

            while (rs.next()) {
                Map<String, Object> stat = new HashMap<>();
                stat.put("tipo", "tabla");
                stat.put("nombre", rs.getString("tabla"));
                stat.put("total", rs.getInt("total"));
                estadisticas.add(stat);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener estadísticas por tabla: " + e.getMessage());
        }

        return estadisticas;
    }

    @Override
    public List<Auditoria> buscarAuditorias(String criterio, String valor, int limite) {
        List<Auditoria> auditorias = new ArrayList<>();
        String sql = "SELECT a.*, u.nombre, u.apellido FROM auditoria a " +
                "JOIN usuarios u ON a.id_usuario = u.id_usuario WHERE ";

        switch (criterio.toLowerCase()) {
            case "accion":
                sql += "a.accion LIKE ? ";
                break;
            case "tabla":
                sql += "a.tabla LIKE ? ";
                break;
            case "usuario":
                sql += "(u.nombre LIKE ? OR u.apellido LIKE ?) ";
                break;
            case "ip":
                sql += "a.direccion_ip LIKE ? ";
                break;
            default:
                sql += "a.accion LIKE ? ";
        }

        sql += "ORDER BY a.fecha_accion DESC LIMIT ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            if ("usuario".equals(criterio.toLowerCase())) {
                pstmt.setString(1, "%" + valor + "%");
                pstmt.setString(2, "%" + valor + "%");
                pstmt.setInt(3, limite);
            } else {
                pstmt.setString(1, "%" + valor + "%");
                pstmt.setInt(2, limite);
            }

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Auditoria auditoria = new Auditoria();
                auditoria.setIdAuditoria(rs.getInt("id_auditoria"));
                auditoria.setIdUsuario(rs.getInt("id_usuario"));
                auditoria.setAccion(rs.getString("accion"));
                auditoria.setTabla(rs.getString("tabla"));
                auditoria.setRegistroId(rs.getString("registro_id"));
                auditoria.setValoresAnteriores(rs.getString("valores_anteriores"));
                auditoria.setValoresNuevos(rs.getString("valores_nuevos"));
                auditoria.setDireccionIP(rs.getString("direccion_ip"));
                auditoria.setUserAgent(rs.getString("user_agent"));
                auditoria.setFechaAccion(rs.getTimestamp("fecha_accion"));
                auditorias.add(auditoria);
            }

        } catch (SQLException e) {
            System.err.println("Error al buscar auditorías: " + e.getMessage());
        }

        return auditorias;
    }

    @Override
    public boolean limpiarAuditoriasAntiguas(int diasAntiguedad) {
        String sql = "DELETE FROM auditoria WHERE fecha_accion < DATE_SUB(NOW(), INTERVAL ? DAY)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, diasAntiguedad);
            int filasEliminadas = pstmt.executeUpdate();

            System.out.println("Auditorías eliminadas: " + filasEliminadas);
            return true;

        } catch (SQLException e) {
            System.err.println("Error al limpiar auditorías antiguas: " + e.getMessage());
            return false;
        }
    }
}
