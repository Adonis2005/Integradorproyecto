package controller;

import modelDAO.UsuarioDAOImpl;
import model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.regex.Pattern;

@WebServlet("/registro")
public class RegistroController extends HttpServlet {
    private UsuarioDAOImpl usuarioDAO;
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
        request.getRequestDispatcher("/WEB-INF/views/registro.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String cedula = request.getParameter("cedula");
        String correo = request.getParameter("correo");
        String contrasena = request.getParameter("contrasena");
        String confirmarContrasena = request.getParameter("confirmarContrasena");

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
        if (confirmarContrasena == null || !contrasena.equals(confirmarContrasena)) {
            errores.append("Las contraseñas no coinciden. ");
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
            request.getRequestDispatcher("/WEB-INF/views/registro.jsp").forward(request, response);
            return;
        }

        // Crear usuario: solo rol Padre (1) permitido desde el registro público
        Usuario usuario = new Usuario();
        usuario.setNombre(nombre.trim());
        usuario.setApellido(apellido.trim());
        usuario.setCedula(cedula.trim());
        usuario.setCorreo(correo.trim().toLowerCase());
        usuario.setContrasena(contrasena);
        usuario.setIdRol(1); // Padre

        if (usuarioDAO.registrar(usuario)) {
            request.setAttribute("exito", "Cuenta creada exitosamente. Puede iniciar sesión.");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Error al registrar el usuario. Intente nuevamente.");
            request.getRequestDispatcher("/WEB-INF/views/registro.jsp").forward(request, response);
        }
    }
}
