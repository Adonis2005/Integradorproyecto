package controller;

import modelDAO.HistorialVacunacionDAOImpl;
import modelDAO.NinoDAOImpl;
import modelDAO.VacunaDAOImpl;
import model.Nino;
import model.Vacuna;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/historial-vacunacion")
public class HistorialVacunacionController extends HttpServlet {
    private HistorialVacunacionDAOImpl historialDAO;
    private NinoDAOImpl ninoDAO;
    private VacunaDAOImpl vacunaDAO;

    @Override
    public void init() throws ServletException {
        historialDAO = new HistorialVacunacionDAOImpl();
        ninoDAO = new NinoDAOImpl();
        vacunaDAO = new VacunaDAOImpl();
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

        String idNinoStr = request.getParameter("id");

        if (idNinoStr != null) {
            // Mostrar historial específico de un niño
            mostrarHistorialNino(request, response, Integer.parseInt(idNinoStr), idUsuario, rol);
        } else {
            // Mostrar lista de niños para seleccionar
            mostrarListaNinos(request, response, idUsuario, rol);
        }
    }

    private void mostrarHistorialNino(HttpServletRequest request, HttpServletResponse response,
                                      int idNino, int idUsuario, int rol)
            throws ServletException, IOException {

        Nino nino = ninoDAO.obtenerPorId(idNino);
        if (nino == null) {
            response.sendRedirect(request.getContextPath() + "/gestion-ninos");
            return;
        }

        // Verificar permisos (padres solo pueden ver sus hijos)
        if (rol == 1 && nino.getIdRepresentante() != idUsuario) {
            response.sendRedirect(request.getContextPath() + "/dashboard-padre");
            return;
        }

        List<Map<String, Object>> esquemaCompleto = historialDAO.obtenerEsquemaCompletoPorNino(idNino);


        List<Map<String, Object>> vacunasPendientes = historialDAO.obtenerVacunasPendientesPorNino(idNino);

        int porcentajeVacunacion = historialDAO.obtenerPorcentajeVacunacion(idNino);

        int edadMeses = nino.getEdadEnMeses();

        request.setAttribute("nino", nino);
        request.setAttribute("esquemaCompleto", esquemaCompleto);
        request.setAttribute("vacunasPendientes", vacunasPendientes);
        request.setAttribute("porcentajeVacunacion", porcentajeVacunacion);
        request.setAttribute("edadMeses", edadMeses);

        request.getRequestDispatcher("/WEB-INF/views/historial-vacunacion.jsp").forward(request, response);
    }

    private void mostrarListaNinos(HttpServletRequest request, HttpServletResponse response,
                                   int idUsuario, int rol)
            throws ServletException, IOException {

        List<model.Nino> ninos;
        if (rol == 1) { // Padre
            ninos = ninoDAO.obtenerPorRepresentante(idUsuario);
        } else { // Médico o Admin
            ninos = ninoDAO.obtenerTodos();
        }

        request.setAttribute("ninos", ninos);
        request.getRequestDispatcher("/WEB-INF/views/lista-ninos-historial.jsp").forward(request, response);
    }
}
