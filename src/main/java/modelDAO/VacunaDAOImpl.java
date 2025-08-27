package modelDAO;

import config.DatabaseConnection;
import interfaces.VacunaDAO;
import model.Vacuna;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class VacunaDAOImpl implements VacunaDAO {

    @Override
    public List<Vacuna> obtenerTodasVacunas() {
        List<Vacuna> vacunas = new ArrayList<>();
        String sql = "SELECT * FROM vacunas ORDER BY edad_recomendada, nombre";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Vacuna vacuna = new Vacuna();
                vacuna.setIdVacuna(rs.getInt("id_vacuna"));
                vacuna.setNombre(rs.getString("nombre"));
                vacuna.setDescripcion(rs.getString("descripcion"));
                vacuna.setEdadRecomendada(rs.getInt("edad_recomendada"));
                vacuna.setDosisTotales(rs.getInt("dosis_totales"));
                vacunas.add(vacuna);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacunas: " + e.getMessage());
        }

        return vacunas;
    }

    @Override
    public Vacuna obtenerVacunaPorId(int idVacuna) {
        String sql = "SELECT * FROM vacunas WHERE id_vacuna = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idVacuna);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                Vacuna vacuna = new Vacuna();
                vacuna.setIdVacuna(rs.getInt("id_vacuna"));
                vacuna.setNombre(rs.getString("nombre"));
                vacuna.setDescripcion(rs.getString("descripcion"));
                vacuna.setEdadRecomendada(rs.getInt("edad_recomendada"));
                vacuna.setDosisTotales(rs.getInt("dosis_totales"));
                return vacuna;
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacuna por ID: " + e.getMessage());
        }

        return null;
    }

    @Override
    public List<Vacuna> obtenerVacunasPorEdad(int edadEnMeses) {
        List<Vacuna> vacunas = new ArrayList<>();
        String sql = "SELECT * FROM vacunas WHERE edad_recomendada <= ? ORDER BY edad_recomendada, nombre";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, edadEnMeses);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Vacuna vacuna = new Vacuna();
                vacuna.setIdVacuna(rs.getInt("id_vacuna"));
                vacuna.setNombre(rs.getString("nombre"));
                vacuna.setDescripcion(rs.getString("descripcion"));
                vacuna.setEdadRecomendada(rs.getInt("edad_recomendada"));
                vacuna.setDosisTotales(rs.getInt("dosis_totales"));
                vacunas.add(vacuna);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacunas por edad: " + e.getMessage());
        }

        return vacunas;
    }

    @Override
    public boolean registrarVacuna(Vacuna vacuna) {
        String sql = "INSERT INTO vacunas (nombre, descripcion, edad_recomendada, dosis_totales) VALUES (?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, vacuna.getNombre());
            pstmt.setString(2, vacuna.getDescripcion());
            pstmt.setInt(3, vacuna.getEdadRecomendada());
            pstmt.setInt(4, vacuna.getDosisTotales());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al registrar vacuna: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean actualizarVacuna(Vacuna vacuna) {
        String sql = "UPDATE vacunas SET nombre = ?, descripcion = ?, edad_recomendada = ?, dosis_totales = ? WHERE id_vacuna = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, vacuna.getNombre());
            pstmt.setString(2, vacuna.getDescripcion());
            pstmt.setInt(3, vacuna.getEdadRecomendada());
            pstmt.setInt(4, vacuna.getDosisTotales());
            pstmt.setInt(5, vacuna.getIdVacuna());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al actualizar vacuna: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean eliminarVacuna(int idVacuna) {
        String sql = "DELETE FROM vacunas WHERE id_vacuna = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idVacuna);
            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al eliminar vacuna: " + e.getMessage());
            return false;
        }
    }

    @Override
    public Vacuna obtenerPorNombre(String nombre) {
        String sql = "SELECT * FROM vacunas WHERE nombre = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, nombre);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                Vacuna vacuna = new Vacuna();
                vacuna.setIdVacuna(rs.getInt("id_vacuna"));
                vacuna.setNombre(rs.getString("nombre"));
                vacuna.setDescripcion(rs.getString("descripcion"));
                vacuna.setEdadRecomendada(rs.getInt("edad_recomendada"));
                vacuna.setDosisTotales(rs.getInt("dosis_totales"));
                return vacuna;
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacuna por nombre: " + e.getMessage());
        }

        return null;
    }

    @Override
    public List<Vacuna> obtenerActivas() {
        // Assuming all vaccines are active by default
        return obtenerTodasVacunas();
    }

    @Override
    public List<Vacuna> obtenerTodas() {
        return obtenerTodasVacunas();
    }

    @Override
    public List<Vacuna> obtenerPorEdad(int edadMeses) {
        return obtenerVacunasPorEdad(edadMeses);
    }

    @Override
    public List<Vacuna> obtenerMultidosis() {
        List<Vacuna> vacunas = new ArrayList<>();
        String sql = "SELECT * FROM vacunas WHERE dosis_totales > 1 ORDER BY edad_recomendada, nombre";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Vacuna vacuna = new Vacuna();
                vacuna.setIdVacuna(rs.getInt("id_vacuna"));
                vacuna.setNombre(rs.getString("nombre"));
                vacuna.setDescripcion(rs.getString("descripcion"));
                vacuna.setEdadRecomendada(rs.getInt("edad_recomendada"));
                vacuna.setDosisTotales(rs.getInt("dosis_totales"));
                vacunas.add(vacuna);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener vacunas multidosis: " + e.getMessage());
        }

        return vacunas;
    }

    @Override
    public boolean registrar(Vacuna vacuna) {
        return registrarVacuna(vacuna);
    }

    @Override
    public Vacuna obtenerPorId(int idVacuna) {
        return obtenerVacunaPorId(idVacuna);
    }

    @Override
    public boolean actualizar(Vacuna vacuna) {
        return actualizarVacuna(vacuna);
    }

    @Override
    public boolean cambiarEstado(int idVacuna, boolean activa) {
        // For now, we'll just return true as we don't have an active field
        return true;
    }

    @Override
    public boolean eliminar(int idVacuna) {
        return eliminarVacuna(idVacuna);
    }

    @Override
    public boolean existeNombre(String nombre) {
        String sql = "SELECT COUNT(*) FROM vacunas WHERE nombre = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, nombre);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }

        } catch (SQLException e) {
            System.err.println("Error al verificar nombre de vacuna: " + e.getMessage());
        }

        return false;
    }

    @Override
    public List<Vacuna> buscar(String criterio, String valor) {
        List<Vacuna> vacunas = new ArrayList<>();
        String sql = "SELECT * FROM vacunas WHERE " + criterio + " LIKE ? ORDER BY edad_recomendada, nombre";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, "%" + valor + "%");
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Vacuna vacuna = new Vacuna();
                vacuna.setIdVacuna(rs.getInt("id_vacuna"));
                vacuna.setNombre(rs.getString("nombre"));
                vacuna.setDescripcion(rs.getString("descripcion"));
                vacuna.setEdadRecomendada(rs.getInt("edad_recomendada"));
                vacuna.setDosisTotales(rs.getInt("dosis_totales"));
                vacunas.add(vacuna);
            }

        } catch (SQLException e) {
            System.err.println("Error al buscar vacunas: " + e.getMessage());
        }

        return vacunas;
    }

    @Override
    public int contarActivas() {
        String sql = "SELECT COUNT(*) FROM vacunas";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            System.err.println("Error al contar vacunas activas: " + e.getMessage());
        }

        return 0;
    }

    @Override
    public List<Map<String, Object>> obtenerEstadisticasAplicacion() {
        List<Map<String, Object>> estadisticas = new ArrayList<>();
        String sql = "SELECT v.nombre, v.dosis_totales, " +
                "COUNT(h.id_historial) as aplicaciones_totales, " +
                "COUNT(DISTINCT h.id_nino) as ninos_vacunados " +
                "FROM vacunas v " +
                "LEFT JOIN historial_vacunacion h ON v.id_vacuna = h.id_vacuna " +
                "GROUP BY v.id_vacuna, v.nombre, v.dosis_totales " +
                "ORDER BY aplicaciones_totales DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Map<String, Object> stat = new HashMap<>();
                stat.put("nombre", rs.getString("nombre"));
                stat.put("dosis_totales", rs.getInt("dosis_totales"));
                stat.put("aplicaciones_totales", rs.getInt("aplicaciones_totales"));
                stat.put("ninos_vacunados", rs.getInt("ninos_vacunados"));
                estadisticas.add(stat);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener estadísticas de aplicación: " + e.getMessage());
        }

        return estadisticas;
    }
}
