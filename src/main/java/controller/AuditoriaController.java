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
import java.util.List;
import java.util.Map;

@WebServlet("/auditoria")
public class AuditoriaController extends HttpServlet {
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
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar autenticación y permisos (solo administradores)
        if (idUsuario == null || rol == null || rol != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String accion = request.getParameter("accion");

        if ("buscar".equals(accion)) {
            buscarAuditorias(request, response);
        } else if ("limpiar".equals(accion)) {
            limpiarAuditorias(request, response);
        } else {
            mostrarDashboardAuditoria(request, response);
        }
    }

    private void mostrarDashboardAuditoria(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Obtener auditorías recientes
        List<Auditoria> auditoriasRecientes = auditoriaDAO.obtenerAuditoriasPorFecha(
                java.time.LocalDate.now().minusDays(7).toString(),
                java.time.LocalDate.now().toString()
        );

        // Obtener estadísticas
        List<Map<String, Object>> estadisticas = auditoriaDAO.obtenerEstadisticasAuditoria();

        request.setAttribute("auditoriasRecientes", auditoriasRecientes.subList(0, Math.min(20, auditoriasRecientes.size())));
        request.setAttribute("estadisticas", estadisticas);
        request.setAttribute("totalAuditorias", auditoriasRecientes.size());

        request.getRequestDispatcher("/WEB-INF/views/auditoria.jsp").forward(request, response);
    }

    private void buscarAuditorias(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String criterio = request.getParameter("criterio");
        String valor = request.getParameter("valor");
        int limite = 50;

        List<Auditoria> resultados = auditoriaDAO.buscarAuditorias(criterio, valor, limite);

        request.setAttribute("resultadosBusqueda", resultados);
        request.setAttribute("criterioBusqueda", criterio);
        request.setAttribute("valorBusqueda", valor);

        mostrarDashboardAuditoria(request, response);
    }

    private void limpiarAuditorias(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String diasStr = request.getParameter("dias");
        int dias = diasStr != null ? Integer.parseInt(diasStr) : 90;

        boolean exito = auditoriaDAO.limpiarAuditoriasAntiguas(dias);

        if (exito) {
            request.setAttribute("exito", "Auditorías antiguas eliminadas exitosamente.");
        } else {
            request.setAttribute("error", "Error al limpiar auditorías antiguas.");
        }

        mostrarDashboardAuditoria(request, response);
    }
}
