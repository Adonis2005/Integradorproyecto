package modelDAO;

import config.DatabaseConnection;
import interfaces.NinoDAO;
import model.Nino;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.time.LocalDate;
import java.time.Period;

public class NinoDAOImpl implements NinoDAO {

    @Override
    public boolean registrar(Nino nino) {
        String sql = "INSERT INTO ninos (nombre, apellido, cedula, fecha_nacimiento, lugar_nacimiento, genero, id_representante) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, nino.getNombre());
            pstmt.setString(2, nino.getApellido());
            pstmt.setString(3, nino.getCedula());
            pstmt.setDate(4, nino.getFechaNacimiento());
            pstmt.setString(5, nino.getLugarNacimiento());
            pstmt.setString(6, nino.getGenero());
            pstmt.setInt(7, nino.getIdRepresentante());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al registrar niño: " + e.getMessage());
            return false;
        }
    }

    @Override
    public List<Nino> obtenerPorRepresentante(int idRepresentante) {
        List<Nino> ninos = new ArrayList<>();
        String sql = "SELECT * FROM ninos WHERE id_representante = ? ORDER BY fecha_nacimiento DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idRepresentante);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Nino nino = new Nino();
                nino.setIdNino(rs.getInt("id_nino"));
                nino.setNombre(rs.getString("nombre"));
                nino.setApellido(rs.getString("apellido"));
                nino.setCedula(rs.getString("cedula"));
                nino.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
                nino.setLugarNacimiento(rs.getString("lugar_nacimiento"));
                nino.setGenero(rs.getString("genero"));
                nino.setIdRepresentante(rs.getInt("id_representante"));
                ninos.add(nino);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener niños por representante: " + e.getMessage());
        }

        return ninos;
    }

    @Override
    public Nino obtenerPorId(int idNino) {
        String sql = "SELECT * FROM ninos WHERE id_nino = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                Nino nino = new Nino();
                nino.setIdNino(rs.getInt("id_nino"));
                nino.setNombre(rs.getString("nombre"));
                nino.setApellido(rs.getString("apellido"));
                nino.setCedula(rs.getString("cedula"));
                nino.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
                nino.setLugarNacimiento(rs.getString("lugar_nacimiento"));
                nino.setGenero(rs.getString("genero"));
                nino.setIdRepresentante(rs.getInt("id_representante"));
                return nino;
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener niño por ID: " + e.getMessage());
        }

        return null;
    }

    @Override
    public Nino obtenerPorCedula(String cedula) {
        String sql = "SELECT * FROM ninos WHERE cedula = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, cedula);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                Nino nino = new Nino();
                nino.setIdNino(rs.getInt("id_nino"));
                nino.setNombre(rs.getString("nombre"));
                nino.setApellido(rs.getString("apellido"));
                nino.setCedula(rs.getString("cedula"));
                nino.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
                nino.setLugarNacimiento(rs.getString("lugar_nacimiento"));
                nino.setGenero(rs.getString("genero"));
                nino.setIdRepresentante(rs.getInt("id_representante"));
                return nino;
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener niño por cédula: " + e.getMessage());
        }

        return null;
    }

    @Override
    public List<Nino> obtenerTodos() {
        List<Nino> ninos = new ArrayList<>();
        String sql = "SELECT n.*, u.nombre as nombre_representante, u.apellido as apellido_representante " +
                "FROM ninos n JOIN usuarios u ON n.id_representante = u.id_usuario " +
                "ORDER BY n.fecha_nacimiento DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Nino nino = new Nino();
                nino.setIdNino(rs.getInt("id_nino"));
                nino.setNombre(rs.getString("nombre"));
                nino.setApellido(rs.getString("apellido"));
                nino.setCedula(rs.getString("cedula"));
                nino.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
                nino.setLugarNacimiento(rs.getString("lugar_nacimiento"));
                nino.setGenero(rs.getString("genero"));
                nino.setIdRepresentante(rs.getInt("id_representante"));
                ninos.add(nino);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener todos los niños: " + e.getMessage());
        }

        return ninos;
    }

    @Override
    public List<Nino> obtenerPorRangoEdad(int edadMinima, int edadMaxima) {
        List<Nino> ninos = new ArrayList<>();
        String sql = "SELECT * FROM ninos WHERE TIMESTAMPDIFF(MONTH, fecha_nacimiento, CURDATE()) BETWEEN ? AND ? ORDER BY fecha_nacimiento DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, edadMinima);
            pstmt.setInt(2, edadMaxima);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Nino nino = new Nino();
                nino.setIdNino(rs.getInt("id_nino"));
                nino.setNombre(rs.getString("nombre"));
                nino.setApellido(rs.getString("apellido"));
                nino.setCedula(rs.getString("cedula"));
                nino.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
                nino.setLugarNacimiento(rs.getString("lugar_nacimiento"));
                nino.setGenero(rs.getString("genero"));
                nino.setIdRepresentante(rs.getInt("id_representante"));
                ninos.add(nino);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener niños por rango de edad: " + e.getMessage());
        }

        return ninos;
    }

    @Override
    public List<Nino> obtenerPorGenero(String genero) {
        List<Nino> ninos = new ArrayList<>();
        String sql = "SELECT * FROM ninos WHERE genero = ? ORDER BY fecha_nacimiento DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, genero);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Nino nino = new Nino();
                nino.setIdNino(rs.getInt("id_nino"));
                nino.setNombre(rs.getString("nombre"));
                nino.setApellido(rs.getString("apellido"));
                nino.setCedula(rs.getString("cedula"));
                nino.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
                nino.setLugarNacimiento(rs.getString("lugar_nacimiento"));
                nino.setGenero(rs.getString("genero"));
                nino.setIdRepresentante(rs.getInt("id_representante"));
                ninos.add(nino);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener niños por género: " + e.getMessage());
        }

        return ninos;
    }

    @Override
    public boolean actualizar(Nino nino) {
        String sql = "UPDATE ninos SET nombre = ?, apellido = ?, cedula = ?, fecha_nacimiento = ?, lugar_nacimiento = ?, genero = ? WHERE id_nino = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, nino.getNombre());
            pstmt.setString(2, nino.getApellido());
            pstmt.setString(3, nino.getCedula());
            pstmt.setDate(4, nino.getFechaNacimiento());
            pstmt.setString(5, nino.getLugarNacimiento());
            pstmt.setString(6, nino.getGenero());
            pstmt.setInt(7, nino.getIdNino());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al actualizar niño: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean eliminar(int idNino) {
        String sql = "DELETE FROM ninos WHERE id_nino = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idNino);
            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al eliminar niño: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean existeCedula(String cedula) {
        String sql = "SELECT COUNT(*) FROM ninos WHERE cedula = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, cedula);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }

        } catch (SQLException e) {
            System.err.println("Error al verificar cédula de niño: " + e.getMessage());
        }

        return false;
    }

    @Override
    public List<Nino> buscar(String criterio, String valor) {
        List<Nino> ninos = new ArrayList<>();
        String sql = "SELECT * FROM ninos WHERE " + criterio + " LIKE ? ORDER BY fecha_nacimiento DESC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, "%" + valor + "%");
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Nino nino = new Nino();
                nino.setIdNino(rs.getInt("id_nino"));
                nino.setNombre(rs.getString("nombre"));
                nino.setApellido(rs.getString("apellido"));
                nino.setCedula(rs.getString("cedula"));
                nino.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
                nino.setLugarNacimiento(rs.getString("lugar_nacimiento"));
                nino.setGenero(rs.getString("genero"));
                nino.setIdRepresentante(rs.getInt("id_representante"));
                ninos.add(nino);
            }

        } catch (SQLException e) {
            System.err.println("Error al buscar niños: " + e.getMessage());
        }

        return ninos;
    }

    @Override
    public int contarTotal() {
        String sql = "SELECT COUNT(*) FROM ninos";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            System.err.println("Error al contar niños: " + e.getMessage());
        }

        return 0;
    }

    @Override
    public int contarPorGenero(String genero) {
        String sql = "SELECT COUNT(*) FROM ninos WHERE genero = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, genero);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            System.err.println("Error al contar niños por género: " + e.getMessage());
        }

        return 0;
    }

    @Override
    public List<Nino> obtenerElegiblesParaVacuna(int idVacuna) {
        List<Nino> ninos = new ArrayList<>();
        String sql = "SELECT n.* FROM ninos n " +
                "JOIN vacunas v ON v.id_vacuna = ? " +
                "WHERE TIMESTAMPDIFF(MONTH, n.fecha_nacimiento, CURDATE()) >= v.edad_recomendada " +
                "AND (SELECT COUNT(*) FROM historial_vacunacion h " +
                "     WHERE h.id_nino = n.id_nino AND h.id_vacuna = v.id_vacuna) < v.dosis_totales";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idVacuna);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Nino nino = new Nino();
                nino.setIdNino(rs.getInt("id_nino"));
                nino.setNombre(rs.getString("nombre"));
                nino.setApellido(rs.getString("apellido"));
                nino.setCedula(rs.getString("cedula"));
                nino.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
                nino.setLugarNacimiento(rs.getString("lugar_nacimiento"));
                nino.setGenero(rs.getString("genero"));
                nino.setIdRepresentante(rs.getInt("id_representante"));
                ninos.add(nino);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener niños elegibles para vacuna: " + e.getMessage());
        }

        return ninos;
    }

}
