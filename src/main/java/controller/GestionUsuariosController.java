package controller;


import interfaces.UsuarioDAO;
import model.Usuario;
import modelDAO.UsuarioDAOImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.regex.Pattern;

@WebServlet("/admin/usuarios")
public class GestionUsuariosController extends HttpServlet {
    private UsuarioDAO usuarioDAO;
    private static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[A-Za-z0-9+_.-]+@(.+)$");
    private static final Pattern CEDULA_PATTERN =
            Pattern.compile("^[0-9]{10}$");

    @Override
    public void init() throws ServletException {
        usuarioDAO = new UsuarioDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar que sea administrador
        if (idUsuario == null || rol == null || rol != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String accion = request.getParameter("accion");

        if ("nuevo".equals(accion)) {
            request.getRequestDispatcher("/WEB-INF/views/usuario-form.jsp").forward(request, response);
        } else if ("editar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Usuario usuario = usuarioDAO.obtenerPorId(id);
            request.setAttribute("usuario", usuario);
            request.setAttribute("accion", "editar");
            request.getRequestDispatcher("/WEB-INF/views/usuario-form.jsp").forward(request, response);
        } else {
            // Listar usuarios
            List<Usuario> usuarios = usuarioDAO.obtenerTodos();
            request.setAttribute("usuarios", usuarios);
            request.getRequestDispatcher("/WEB-INF/views/gestion-usuarios.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        if (idUsuario == null || rol == null || rol != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String accion = request.getParameter("accion");

        if ("crear".equals(accion)) {
            crearUsuario(request, response);
        } else if ("actualizar".equals(accion)) {
            actualizarUsuario(request, response);
        } else if ("eliminar".equals(accion)) {
            eliminarUsuario(request, response);
        }
    }

    private void crearUsuario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String cedula = request.getParameter("cedula");
        String correo = request.getParameter("correo");
        String contrasena = request.getParameter("contrasena");
        String rolStr = request.getParameter("rol");
        String telefono = request.getParameter("telefono");
        String direccion = request.getParameter("direccion");

        // Validaciones
        StringBuilder errores = new StringBuilder();

        if (nombre == null || nombre.trim().isEmpty()) {
            errores.append("El nombre es obligatorio. ");
        }
        if (apellido == null || apellido.trim().isEmpty()) {
            errores.append("El apellido es obligatorio. ");
        }
        if (cedula == null || !CEDULA_PATTERN.matcher(cedula).matches()) {
            errores.append("La cédula debe tener 10 dígitos. ");
        }
        if (correo == null || !EMAIL_PATTERN.matcher(correo).matches()) {
            errores.append("El correo electrónico no es válido. ");
        }
        if (contrasena == null || contrasena.length() < 6) {
            errores.append("La contraseña debe tener al menos 6 caracteres. ");
        }
        if (rolStr == null || rolStr.trim().isEmpty()) {
            errores.append("Debe seleccionar un rol. ");
        }

        // Verificar existencia
        if (usuarioDAO.existeCorreo(correo)) {
            errores.append("Ya existe un usuario con este correo electrónico. ");
        }
        if (usuarioDAO.existeCedula(cedula)) {
            errores.append("Ya existe un usuario con esta cédula. ");
        }

        if (errores.length() > 0) {
            request.setAttribute("error", errores.toString());
            request.setAttribute("nombre", nombre);
            request.setAttribute("apellido", apellido);
            request.setAttribute("cedula", cedula);
            request.setAttribute("correo", correo);
            request.setAttribute("rol", rolStr);
            request.setAttribute("telefono", telefono);
            request.setAttribute("direccion", direccion);
            request.getRequestDispatcher("/WEB-INF/views/usuario-form.jsp").forward(request, response);
            return;
        }

        // Crear usuario
        Usuario usuario = new Usuario();
        usuario.setNombre(nombre.trim());
        usuario.setApellido(apellido.trim());
        usuario.setCedula(cedula.trim());
        usuario.setCorreo(correo.trim().toLowerCase());
        usuario.setContrasena(contrasena);
        usuario.setIdRol(Integer.parseInt(rolStr));
        usuario.setTelefono(telefono != null ? telefono.trim() : "");
        usuario.setDireccion(direccion != null ? direccion.trim() : "");

        if (usuarioDAO.registrar(usuario)) {
            response.sendRedirect(request.getContextPath() + "/admin/usuarios?exito=Usuario creado exitosamente");
        } else {
            request.setAttribute("error", "Error al crear el usuario. Intente nuevamente.");
            request.getRequestDispatcher("/WEB-INF/views/usuario-form.jsp").forward(request, response);
        }
    }

    private void actualizarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String cedula = request.getParameter("cedula");
        String correo = request.getParameter("correo");
        String rolStr = request.getParameter("rol");
        String telefono = request.getParameter("telefono");
        String direccion = request.getParameter("direccion");

        // Validaciones similares a crear
        StringBuilder errores = new StringBuilder();

        if (nombre == null || nombre.trim().isEmpty()) {
            errores.append("El nombre es obligatorio. ");
        }
        if (apellido == null || apellido.trim().isEmpty()) {
            errores.append("El apellido es obligatorio. ");
        }
        if (cedula == null || !CEDULA_PATTERN.matcher(cedula).matches()) {
            errores.append("La cédula debe tener 10 dígitos. ");
        }
        if (correo == null || !EMAIL_PATTERN.matcher(correo).matches()) {
            errores.append("El correo electrónico no es válido. ");
        }
        if (rolStr == null || rolStr.trim().isEmpty()) {
            errores.append("Debe seleccionar un rol. ");
        }

        if (errores.length() > 0) {
            request.setAttribute("error", errores.toString());
            Usuario usuario = usuarioDAO.obtenerPorId(id);
            request.setAttribute("usuario", usuario);
            request.setAttribute("accion", "editar");
            request.getRequestDispatcher("/WEB-INF/views/usuario-form.jsp").forward(request, response);
            return;
        }

        // Actualizar usuario
        Usuario usuario = usuarioDAO.obtenerPorId(id);
        usuario.setNombre(nombre.trim());
        usuario.setApellido(apellido.trim());
        usuario.setCedula(cedula.trim());
        usuario.setCorreo(correo.trim().toLowerCase());
        usuario.setIdRol(Integer.parseInt(rolStr));
        usuario.setTelefono(telefono != null ? telefono.trim() : "");
        usuario.setDireccion(direccion != null ? direccion.trim() : "");

        if (usuarioDAO.actualizar(usuario)) {
            response.sendRedirect(request.getContextPath() + "/admin/usuarios?exito=Usuario actualizado exitosamente");
        } else {
            request.setAttribute("error", "Error al actualizar el usuario. Intente nuevamente.");
            request.setAttribute("usuario", usuario);
            request.setAttribute("accion", "editar");
            request.getRequestDispatcher("/WEB-INF/views/usuario-form.jsp").forward(request, response);
        }
    }

    private void eliminarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        // No permitir eliminar al usuario actual
        HttpSession session = request.getSession();
        Integer idUsuarioActual = (Integer) session.getAttribute("idUsuario");

        if (id == idUsuarioActual) {
            response.sendRedirect(request.getContextPath() + "/admin/usuarios?error=No puede eliminar su propia cuenta");
            return;
        }

        if (usuarioDAO.eliminar(id)) {
            response.sendRedirect(request.getContextPath() + "/admin/usuarios?exito=Usuario eliminado exitosamente");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/usuarios?error=Error al eliminar el usuario");
        }
    }
}
