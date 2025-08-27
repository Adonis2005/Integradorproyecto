package modelDAO;

import config.DatabaseConnection;
import interfaces.CentroSaludDAO;
import model.CentroSalud;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CentroSaludDAOImpl implements CentroSaludDAO {

    @Override
    public List<CentroSalud> obtenerTodosCentros() {
        List<CentroSalud> centros = new ArrayList<>();
        String sql = "SELECT * FROM centros_salud ORDER BY nombre";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                CentroSalud centro = new CentroSalud();
                centro.setIdCentroSalud(rs.getInt("id_centro_salud"));
                centro.setNombre(rs.getString("nombre"));
                centro.setDireccion(rs.getString("direccion"));
                centro.setLatitud(rs.getDouble("latitud"));
                centro.setLongitud(rs.getDouble("longitud"));
                centros.add(centro);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener centros de salud: " + e.getMessage());
        }

        return centros;
    }

    @Override
    public CentroSalud obtenerCentroPorId(int idCentro) {
        String sql = "SELECT * FROM centros_salud WHERE id_centro_salud = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idCentro);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                CentroSalud centro = new CentroSalud();
                centro.setIdCentroSalud(rs.getInt("id_centro_salud"));
                centro.setNombre(rs.getString("nombre"));
                centro.setDireccion(rs.getString("direccion"));
                centro.setLatitud(rs.getDouble("latitud"));
                centro.setLongitud(rs.getDouble("longitud"));
                return centro;
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener centro por ID: " + e.getMessage());
        }

        return null;
    }

    @Override
    public boolean crearCentro(CentroSalud centro) {
        String sql = "INSERT INTO centros_salud (nombre, direccion, latitud, longitud) VALUES (?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, centro.getNombre());
            pstmt.setString(2, centro.getDireccion());
            pstmt.setDouble(3, centro.getLatitud());
            pstmt.setDouble(4, centro.getLongitud());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al crear centro: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean actualizarCentro(CentroSalud centro) {
        String sql = "UPDATE centros_salud SET nombre = ?, direccion = ?, latitud = ?, longitud = ? WHERE id_centro_salud = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, centro.getNombre());
            pstmt.setString(2, centro.getDireccion());
            pstmt.setDouble(3, centro.getLatitud());
            pstmt.setDouble(4, centro.getLongitud());
            pstmt.setInt(5, centro.getIdCentroSalud());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al actualizar centro: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean eliminarCentro(int idCentro) {
        String sql = "DELETE FROM centros_salud WHERE id_centro_salud = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idCentro);
            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al eliminar centro: " + e.getMessage());
            return false;
        }
    }

    @Override
    public List<CentroSalud> obtenerCentrosConGPS() {
        List<CentroSalud> centros = new ArrayList<>();
        String sql = "SELECT * FROM centros_salud WHERE latitud IS NOT NULL AND longitud IS NOT NULL ORDER BY nombre";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                CentroSalud centro = new CentroSalud();
                centro.setIdCentroSalud(rs.getInt("id_centro_salud"));
                centro.setNombre(rs.getString("nombre"));
                centro.setDireccion(rs.getString("direccion"));
                centro.setLatitud(rs.getDouble("latitud"));
                centro.setLongitud(rs.getDouble("longitud"));
                centros.add(centro);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener centros con GPS: " + e.getMessage());
        }

        return centros;
    }
}
