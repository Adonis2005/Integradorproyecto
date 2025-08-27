package controller;


import interfaces.AlertaDAO;
import interfaces.HistorialVacunacionDAO;
import interfaces.NinoDAO;
import interfaces.VacunaDAO;
import model.Nino;
import model.Vacuna;
import model.HistorialVacunacion;
import model.Alerta;
import modelDAO.AlertaDAOImpl;
import modelDAO.HistorialVacunacionDAOImpl;
import modelDAO.NinoDAOImpl;
import modelDAO.VacunaDAOImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.sql.Date;
import java.time.LocalDate;
import java.util.Arrays;

@WebServlet("/dashboard-medico")
public class DashboardMedicoController extends HttpServlet {
    private NinoDAO ninoDAO;
    private VacunaDAO vacunaDAO;
    private HistorialVacunacionDAO historialDAO;
    private AlertaDAO alertaDAO;

    @Override
    public void init() throws ServletException {
        ninoDAO = new NinoDAOImpl();
        vacunaDAO = new VacunaDAOImpl();
        historialDAO = new HistorialVacunacionDAOImpl();
        alertaDAO = new AlertaDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar autenticación y rol
        if (idUsuario == null || rol == null || rol != 2) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Obtener todos los niños para el médico
        List<Nino> ninos = ninoDAO.obtenerTodos();
        request.setAttribute("ninos", ninos);

        // Obtener todas las vacunas
        List<Vacuna> vacunas = vacunaDAO.obtenerTodasVacunas();
        request.setAttribute("vacunas", vacunas);

        // Obtener estadísticas del día
        Map<String, Integer> estadisticas = obtenerEstadisticasDiarias();
        request.setAttribute("estadisticas", estadisticas);

        // Obtener alertas recientes
        List<Alerta> alertasRecientes = (List<Alerta>) alertaDAO.obtenerEstadisticas();
        request.setAttribute("alertasRecientes", alertasRecientes);

        // Obtener vacunas programadas para hoy
        List<Map<String, Object>> vacunasProgramadas = obtenerVacunasProgramadasHoy();
        request.setAttribute("vacunasProgramadas", vacunasProgramadas);

        // Obtener inventario de vacunas
        List<Map<String, Object>> inventarioVacunas = obtenerInventarioVacunas();
        request.setAttribute("inventarioVacunas", inventarioVacunas);

        // Obtener niños con esquemas atrasados
        List<Map<String, Object>> ninosAtrasados = obtenerNinosEsquemasAtrasados();
        request.setAttribute("ninosAtrasados", ninosAtrasados);

        request.getRequestDispatcher("/WEB-INF/views/dashboard-medico.jsp").forward(request, response);
    }

    private Map<String, Integer> obtenerEstadisticasDiarias() {
        Map<String, Integer> stats = new HashMap<>();
        Date hoy = Date.valueOf(LocalDate.now());

        // Total de niños registrados
        stats.put("totalNinos", ninoDAO.obtenerTodos().size());

        // Vacunas aplicadas hoy
        stats.put("vacunasHoy", historialDAO.obtenerPorFechas(hoy, hoy).size());

        // Vacunas pendientes (próximas 7 días)
        stats.put("vacunasPendientes", calcularVacunasPendientes());

        // Cobertura promedio
        stats.put("coberturaPromedio", calcularCoberturaPromedio());

        return stats;
    }

    private int calcularVacunasPendientes() {
        // Lógica para calcular vacunas pendientes basada en edad y esquema
        return 23; // Placeholder - implementar lógica real
    }

    private int calcularCoberturaPromedio() {
        // Lógica para calcular cobertura promedio
        return 89; // Placeholder - implementar lógica real
    }

    private List<Map<String, Object>> obtenerVacunasProgramadasHoy() {
        // Implementar lógica para obtener citas programadas
        return Arrays.asList(); // Placeholder
    }

    private List<Map<String, Object>> obtenerInventarioVacunas() {
        // Implementar lógica para inventario de vacunas
        return Arrays.asList(); // Placeholder
    }

    private List<Map<String, Object>> obtenerNinosEsquemasAtrasados() {
        // Implementar lógica para niños con esquemas atrasados
        return Arrays.asList(); // Placeholder
    }
}
