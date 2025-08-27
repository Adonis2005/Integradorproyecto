package controller;

import interfaces.NinoDAO;
import interfaces.ReporteDAO;
import interfaces.UsuarioDAO;
import modelDAO.UsuarioDAOImpl;
import modelDAO.NinoDAOImpl;
import modelDAO.ReporteDAOImpl;
import model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/dashboard-admin")
public class DashboardAdminController extends HttpServlet {
    private UsuarioDAO usuarioDAO;
    private NinoDAO ninoDAO;
    private ReporteDAO reporteDAO;
    
    @Override
    public void init() throws ServletException {
        usuarioDAO = new UsuarioDAOImpl();
        ninoDAO = new NinoDAOImpl();
        reporteDAO = new ReporteDAOImpl();
    }

    // ...código anterior...

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar autenticación y rol de administrador
        if (idUsuario == null || rol == null || rol != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Obtener estadísticas generales
        Map<String, Object> estadisticas = reporteDAO.obtenerEstadisticasGenerales();
        request.setAttribute("estadisticas", estadisticas);

        // Obtener usuarios recientes
        List<Usuario> usuarios = usuarioDAO.obtenerTodos(); // <-- CAMBIO AQUÍ
        request.setAttribute("usuarios", usuarios.subList(0, Math.min(5, usuarios.size())));
        request.setAttribute("totalUsuarios", usuarios.size());

        // Obtener cobertura vacunal
        List<Map<String, Object>> coberturaVacunal = reporteDAO.obtenerCoberturaVacunal();
        request.setAttribute("coberturaVacunal", coberturaVacunal.subList(0, Math.min(5, coberturaVacunal.size())));

        request.getRequestDispatcher("/WEB-INF/views/dashboard-admin.jsp").forward(request, response);
    }
}