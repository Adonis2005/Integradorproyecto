package controller;

import modelDAO.NinoDAOImpl;
import modelDAO.HistorialVacunacionDAOImpl;
import modelDAO.AlertaDAOImpl;
import modelDAO.VacunaDAOImpl;
import model.Nino;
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
import java.util.Calendar;
import java.util.Date;
import java.text.SimpleDateFormat;
import java.util.Arrays;

@WebServlet("/dashboard-padre")
public class DashboardPadreController extends HttpServlet {
    private NinoDAOImpl ninoDAO;
    private HistorialVacunacionDAOImpl historialDAO;
    private AlertaDAOImpl alertaDAO;
    private VacunaDAOImpl vacunaDAO;

    @Override
    public void init() throws ServletException {
        ninoDAO = new NinoDAOImpl();
        historialDAO = new HistorialVacunacionDAOImpl();
        alertaDAO = new AlertaDAOImpl();
        vacunaDAO = new VacunaDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar autenticación y rol
        if (idUsuario == null || rol == null || rol != 1) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Obtener niños del representante
        List<Nino> ninos = ninoDAO.obtenerPorRepresentante(idUsuario);
        request.setAttribute("ninos", ninos);

        // Estadísticas generales
        int totalNinos = ninos.size();
        int totalVacunasPendientes = 0;
        int totalProximasCitas = 0;
        double promedioVacunacion = 0.0;

        Map<Integer, Map<String, Object>> estadisticasNinos = new HashMap<>();

        for (Nino nino : ninos) {
            Map<String, Object> stats = new HashMap<>();

            // Porcentaje de vacunación
            int porcentaje = historialDAO.obtenerPorcentajeVacunacion(nino.getIdNino());
            stats.put("porcentaje", porcentaje);
            promedioVacunacion += porcentaje;

            // Vacunas pendientes
            List<Map<String, Object>> pendientes = historialDAO.obtenerVacunasPendientesPorNino(nino.getIdNino());
            stats.put("pendientes", pendientes);
            totalVacunasPendientes += pendientes.size();

            // Esquema completo
            List<Map<String, Object>> esquema = historialDAO.obtenerEsquemaCompletoPorNino(nino.getIdNino());
            stats.put("esquema", esquema);

            // Próximas vacunas (simulado)
            List<Map<String, Object>> proximas = alertaDAO.obtenerProximasVacunas(30);
            stats.put("proximas", proximas);
            totalProximasCitas += proximas.size();

            estadisticasNinos.put(nino.getIdNino(), stats);
        }

        if (totalNinos > 0) {
            promedioVacunacion = promedioVacunacion / totalNinos;
        }

        // Generar calendario del mes actual
        Calendar cal = Calendar.getInstance();
        Map<String, Object> calendarioData = generarCalendario(cal, ninos);

        // Obtener alertas recientes
        List<Map<String, Object>> alertasRecientes = alertaDAO.obtenerAlertasPorUsuario(idUsuario, 5);

        // Centros de salud del Centro Histórico de Quito
        List<Map<String, String>> centrosSalud = obtenerCentrosSaludCentroHistorico();

        // Establecer atributos
        request.setAttribute("totalNinos", totalNinos);
        request.setAttribute("totalVacunasPendientes", totalVacunasPendientes);
        request.setAttribute("totalProximasCitas", totalProximasCitas);
        request.setAttribute("promedioVacunacion", Math.round(promedioVacunacion));
        request.setAttribute("estadisticasNinos", estadisticasNinos);
        request.setAttribute("calendarioData", calendarioData);
        request.setAttribute("alertasRecientes", alertasRecientes);
        request.setAttribute("centrosSalud", centrosSalud);

        request.getRequestDispatcher("/WEB-INF/views/dashboard-padre.jsp").forward(request, response);
    }

    private Map<String, Object> generarCalendario(Calendar cal, List<Nino> ninos) {
        Map<String, Object> calendarioData = new HashMap<>();

        // Configurar calendario
        cal.set(Calendar.DAY_OF_MONTH, 1);
        int primerDiaSemana = cal.get(Calendar.DAY_OF_WEEK) - 1;
        int diasEnMes = cal.getActualMaximum(Calendar.DAY_OF_MONTH);

        String[] meses = {"Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
                "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"};

        calendarioData.put("mes", meses[cal.get(Calendar.MONTH)]);
        calendarioData.put("anio", cal.get(Calendar.YEAR));
        calendarioData.put("primerDiaSemana", primerDiaSemana);
        calendarioData.put("diasEnMes", diasEnMes);

        // Generar eventos del calendario (vacunas próximas)
        Map<Integer, List<String>> eventos = new HashMap<>();

        // Simular algunas citas próximas
        if (!ninos.isEmpty()) {
            eventos.put(15, Arrays.asList("2da Dosis: Pentavalente - " + ninos.get(0).getNombre()));
            eventos.put(22, Arrays.asList("Vacuna SRP - " + ninos.get(0).getNombre()));
            if (ninos.size() > 1) {
                eventos.put(28, Arrays.asList("Control de vacunas - " + ninos.get(1).getNombre()));
            }
        }

        calendarioData.put("eventos", eventos);

        return calendarioData;
    }

    private List<Map<String, String>> obtenerCentrosSaludCentroHistorico() {
        return Arrays.asList(
                new HashMap<String, String>() {{
                    put("nombre", "Centro de Salud La Merced");
                    put("direccion", "Calle Cuenca y Chile");
                    put("telefono", "02-295-1234");
                    put("lat", "-0.2201");
                    put("lng", "-78.5123");
                }},
                new HashMap<String, String>() {{
                    put("nombre", "Centro de Salud San Roque");
                    put("direccion", "Plaza San Roque");
                    put("telefono", "02-295-5678");
                    put("lat", "-0.2189");
                    put("lng", "-78.5145");
                }},
                new HashMap<String, String>() {{
                    put("nombre", "Centro de Salud El Placer");
                    put("direccion", "Calle Rocafuerte y García Moreno");
                    put("telefono", "02-295-9012");
                    put("lat", "-0.2234");
                    put("lng", "-78.5167");
                }},
                new HashMap<String, String>() {{
                    put("nombre", "Centro de Salud San Marcos");
                    put("direccion", "Plaza San Marcos");
                    put("telefono", "02-295-3456");
                    put("lat", "-0.2156");
                    put("lng", "-78.5134");
                }},
                new HashMap<String, String>() {{
                    put("nombre", "Centro de Salud La Loma");
                    put("direccion", "Calle Imbabura y Loja");
                    put("telefono", "02-295-7890");
                    put("lat", "-0.2178");
                    put("lng", "-78.5089");
                }}
        );
    }
}
