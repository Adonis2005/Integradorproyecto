package controller;

import modelDAO.AlertaDAOImpl;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/alertas")
public class AlertasController extends HttpServlet {
    private AlertaDAOImpl alertaDAO;

    @Override
    public void init() throws ServletException {
        alertaDAO = new AlertaDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        if (idUsuario == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Obtener diferentes tipos de alertas
        List<Map<String, Object>> vacunasPendientes = alertaDAO.obtenerVacunasPendientes();
        List<Map<String, Object>> vacunasVencidas = alertaDAO.obtenerVacunasVencidas();
        List<Map<String, Object>> esquemasAtrasados = alertaDAO.obtenerEsquemasAtrasados();
        List<Map<String, Object>> proximasVacunas = alertaDAO.obtenerProximasVacunas(30);

        request.setAttribute("vacunasPendientes", vacunasPendientes);
        request.setAttribute("vacunasVencidas", vacunasVencidas);
        request.setAttribute("esquemasAtrasados", esquemasAtrasados);
        request.setAttribute("proximasVacunas", proximasVacunas);

        // Calcular estadísticas
        int totalAlertas = vacunasPendientes.size() + vacunasVencidas.size() +
                esquemasAtrasados.size() + proximasVacunas.size();
        int alertasCriticas = (int) vacunasVencidas.size() +
                (int) esquemasAtrasados.stream()
                        .filter(e -> "CRITICA".equals(e.get("prioridad")))
                        .count();

        request.setAttribute("totalAlertas", totalAlertas);
        request.setAttribute("alertasCriticas", alertasCriticas);

        request.getRequestDispatcher("/WEB-INF/views/alertas.jsp").forward(request, response);
    }
}
