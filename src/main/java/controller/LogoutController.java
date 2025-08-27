package controller;

import modelDAO.AuditoriaDAOImpl;
import model.Auditoria;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutController extends HttpServlet {
    private AuditoriaDAOImpl auditoriaDAO;

    @Override
    public void init() throws ServletException {
        auditoriaDAO = new AuditoriaDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");

        if (idUsuario != null) {
            // Registrar logout en auditoría
            Auditoria auditoria = new Auditoria();
            auditoria.setIdUsuario(idUsuario);
            auditoria.setAccion("LOGOUT");
            auditoria.setTabla("usuarios");
            auditoria.setRegistroId(idUsuario.toString());
            auditoria.setValoresAnteriores("sesion_activa");
            auditoria.setValoresNuevos("sesion_cerrada");
            auditoria.setDireccionIP(obtenerDireccionIP(request));
            auditoria.setUserAgent(request.getHeader("User-Agent"));

            auditoriaDAO.registrarAccion(auditoria);
        }

        // Invalidar sesión
        session.invalidate();

        // Redirigir al login con mensaje
        request.setAttribute("exito", "Sesión cerrada exitosamente.");
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private String obtenerDireccionIP(HttpServletRequest request) {
        String ip = request.getHeader("X-Forwarded-For");
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("Proxy-Client-IP");
        }
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("WL-Proxy-Client-IP");
        }
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getRemoteAddr();
        }
        return ip;
    }
}
