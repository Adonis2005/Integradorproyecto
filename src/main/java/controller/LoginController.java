package controller;

import modelDAO.UsuarioDAOImpl;
import model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    private UsuarioDAOImpl usuarioDAO;

    @Override
    public void init() throws ServletException {
        usuarioDAO = new UsuarioDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String cedula = request.getParameter("cedula");
        String contrasena = request.getParameter("contrasena");

        // Validaciones básicas
        if (cedula == null || cedula.trim().isEmpty() ||
                contrasena == null || contrasena.trim().isEmpty()) {
            request.setAttribute("error", "Por favor complete todos los campos");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
            return;
        }

        Usuario usuario = usuarioDAO.validarCredenciales(cedula, contrasena);

        if (usuario != null) {
            // Login exitoso
            HttpSession session = request.getSession();
            session.setAttribute("usuario", usuario);
            session.setAttribute("idUsuario", usuario.getIdUsuario());
            session.setAttribute("nombreCompleto", usuario.getNombre() + " " + usuario.getApellido());
            session.setAttribute("rol", usuario.getIdRol());

            // Redireccionar según el rol
            switch (usuario.getIdRol()) {
                case 1: // Padre
                    response.sendRedirect(request.getContextPath() + "/dashboard-padre");
                    break;
                case 2: // Médico/Enfermería
                    response.sendRedirect(request.getContextPath() + "/dashboard-medico");
                    break;
                case 3: // Administrador
                    response.sendRedirect(request.getContextPath() + "/dashboard-admin");
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/dashboard-padre");
                    break;
            }
        } else {
            // Login fallido
            request.setAttribute("error", "Credenciales incorrectas");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
        }
    }
}
