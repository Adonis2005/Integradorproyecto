package modelDAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import config.DatabaseConnection;
import model.Usuario;
import interfaces.UsuarioDAO;

public class UsuarioDAOImpl implements UsuarioDAO {

    // Helper method to map a ResultSet row to a Usuario object
    private Usuario mapearUsuario(ResultSet rs) throws SQLException {
        Usuario u = new Usuario();
        u.setIdUsuario(rs.getInt("id_usuario"));
        u.setNombre(rs.getString("nombre"));
        u.setApellido(rs.getString("apellido"));
        u.setCedula(rs.getString("cedula"));
        u.setCorreo(rs.getString("correo"));
        // Check for 'contrasena' column before setting it, as not all queries include it
        if (hasColumn(rs, "contrasena")) {
            u.setContrasena(rs.getString("contrasena"));
        }
        u.setIdRol(rs.getInt("id_rol"));
        u.setIdCentroSalud(rs.getInt("id_centro_salud"));
        // Check for 'nombre_rol' and 'centro_salud_nombre' columns for join queries
        if (hasColumn(rs, "nombre_rol")) {
            u.setNombreRol(rs.getString("nombre_rol"));
        }
        if (hasColumn(rs, "centro_salud_nombre")) {
            u.setNombreCentroSalud(rs.getString("centro_salud_nombre"));
        }
        return u;
    }

    // Helper method to check if a column exists in a ResultSet
    private boolean hasColumn(ResultSet rs, String columnName) {
        try {
            rs.findColumn(columnName);
            return true;
        } catch (SQLException e) {
            return false;
        }
    }

    @Override
    public Usuario autenticar(String identificador, String contrasena) {
        String sql = "SELECT u.*, r.nombre AS nombre_rol, c.nombre AS centro_salud_nombre " +
                "FROM usuarios u LEFT JOIN roles r ON u.id_rol = r.id_rol LEFT JOIN centros_salud c ON u.id_centro_salud = c.id_centro " +
                "WHERE (u.correo = ? OR u.cedula = ?) AND u.contrasena = ?";
        Usuario usuario = null;
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, identificador);
            ps.setString(2, identificador);
            ps.setString(3, contrasena);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    usuario = mapearUsuario(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuario;
    }

    @Override
    public Usuario validarCredenciales(String cedula, String contrasena) {
        return autenticar(cedula, contrasena);
    }

    @Override
    public boolean registrar(Usuario usuario) {
        String sql = "INSERT INTO usuarios (nombre, apellido, cedula, correo, contrasena, id_rol, id_centro_salud) VALUES (?,?,?,?,?,?,?)";
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, usuario.getNombre());
            ps.setString(2, usuario.getApellido());
            ps.setString(3, usuario.getCedula());
            ps.setString(4, usuario.getCorreo());
            ps.setString(5, usuario.getContrasena());
            ps.setInt(6, usuario.getIdRol());
            ps.setInt(7, usuario.getIdCentroSalud());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean existeCorreo(String correo) {
        String sql = "SELECT COUNT(*) FROM usuarios WHERE correo = ?";
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, correo);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean existeCedula(String cedula) {
        String sql = "SELECT COUNT(*) FROM usuarios WHERE cedula = ?";
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, cedula);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Usuario> obtenerTodos() {
        String sql = "SELECT u.id_usuario, u.nombre, u.apellido, u.cedula, u.correo, u.id_rol, u.id_centro_salud, " +
                "r.nombre AS nombre_rol, c.nombre AS centro_salud_nombre " +
                "FROM usuarios u LEFT JOIN roles r ON u.id_rol = r.id_rol " +
                "LEFT JOIN centros_salud c ON u.id_centro_salud = c.id_centro"; // <-- CORREGIDO AQUÍ
        List<Usuario> usuarios = new ArrayList<>();
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                usuarios.add(mapearUsuario(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuarios;
    }

    @Override
    public Usuario obtenerPorId(int idUsuario) {
        String sql = "SELECT u.*, r.nombre AS nombre_rol, c.nombre AS centro_salud_nombre " +
                "FROM usuarios u LEFT JOIN roles r ON u.id_rol = r.id_rol LEFT JOIN centros_salud c ON u.id_centro_salud = c.id_centro " + // <-- CORREGIDO AQUÍ
                "WHERE u.id_usuario = ?";
        Usuario usuario = null;
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    usuario = mapearUsuario(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuario;
    }

    @Override
    public boolean actualizar(Usuario usuario) {
        String sql = "UPDATE usuarios SET nombre = ?, apellido = ?, cedula = ?, correo = ?, id_rol = ?, id_centro_salud = ? WHERE id_usuario = ?";
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, usuario.getNombre());
            ps.setString(2, usuario.getApellido());
            ps.setString(3, usuario.getCedula());
            ps.setString(4, usuario.getCorreo());
            ps.setInt(5, usuario.getIdRol());
            ps.setInt(6, usuario.getIdCentroSalud());
            ps.setInt(7, usuario.getIdUsuario());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean actualizarContrasena(int idUsuario, String nuevaContrasena) {
        String sql = "UPDATE usuarios SET contrasena = ? WHERE id_usuario = ?";
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, nuevaContrasena);
            ps.setInt(2, idUsuario);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean eliminar(int idUsuario) {
        String sql = "DELETE FROM usuarios WHERE id_usuario = ?";
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean cambiarEstado(int idUsuario, boolean activo) {
        String sql = "UPDATE usuarios SET activo = ? WHERE id_usuario = ?";
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setBoolean(1, activo);
            ps.setInt(2, idUsuario);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Usuario> buscar(String criterio, String valor) {
        String sql = "SELECT u.id_usuario, u.nombre, u.apellido, u.cedula, u.correo, u.id_rol, u.id_centro_salud " +
                "FROM usuarios u WHERE " + criterio + " LIKE ?";
        List<Usuario> usuarios = new ArrayList<>();
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, "%" + valor + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    usuarios.add(mapearUsuario(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuarios;
    }

    @Override
    public List<Usuario> obtenerPorCentroSalud(int idCentroSalud) {
        String sql = "SELECT u.*, r.nombre AS nombre_rol, c.nombre AS centro_salud_nombre " +
                "FROM usuarios u LEFT JOIN roles r ON u.id_rol = r.id_rol " +
                "LEFT JOIN centros_salud c ON u.id_centro_salud = c.id_centro " + // <-- CORREGIDO AQUÍ
                "WHERE u.id_centro_salud = ?";
        List<Usuario> usuarios = new ArrayList<>();
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idCentroSalud);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    usuarios.add(mapearUsuario(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuarios;
    }

    @Override
    public List<Usuario> obtenerPorRol(int idRol) {
        String sql = "SELECT u.*, r.nombre AS nombre_rol, c.nombre AS centro_salud_nombre " +
                "FROM usuarios u LEFT JOIN roles r ON u.id_rol = r.id_rol " +
                "LEFT JOIN centros_salud c ON u.id_centro_salud = c.id_centro " + // <-- CORREGIDO AQUÍ
                "WHERE u.id_rol = ?";
        List<Usuario> usuarios = new ArrayList<>();
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idRol);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    usuarios.add(mapearUsuario(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuarios;
    }

    @Override
    public Usuario obtenerPorCedula(String cedula) {
        String sql = "SELECT u.*, r.nombre AS nombre_rol, c.nombre AS centro_salud_nombre " +
                "FROM usuarios u LEFT JOIN roles r ON u.id_rol = r.id_rol LEFT JOIN centros_salud c ON u.id_centro_salud = c.id_centro " + // <-- CORREGIDO AQUÍ
                "WHERE u.cedula = ?";
        Usuario usuario = null;
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, cedula);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    usuario = mapearUsuario(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuario;
    }

    @Override
    public Usuario obtenerPorCorreo(String correo) {
        String sql = "SELECT u.*, r.nombre AS nombre_rol, c.nombre AS centro_salud_nombre " +
                "FROM usuarios u LEFT JOIN roles r ON u.id_rol = r.id_rol LEFT JOIN centros_salud c ON u.id_centro_salud = c.id_centro " + // <-- CORREGIDO AQUÍ
                "WHERE u.correo = ?";
        Usuario usuario = null;
        try (Connection cn = DatabaseConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, correo);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    usuario = mapearUsuario(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuario;
    }
}