package controller;

import modelDAO.NinoDAOImpl;
import modelDAO.HistorialVacunacionDAOImpl;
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

@WebServlet("/certificados")
public class CertificadosController extends HttpServlet {
    private NinoDAOImpl ninoDAO;
    private HistorialVacunacionDAOImpl historialDAO;

    @Override
    public void init() throws ServletException {
        ninoDAO = new NinoDAOImpl();
        historialDAO = new HistorialVacunacionDAOImpl();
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

        String idNinoParam = request.getParameter("id");

        if (idNinoParam != null) {
            // Mostrar certificados de un niño específico
            int idNino = Integer.parseInt(idNinoParam);
            Nino nino = ninoDAO.obtenerPorId(idNino);

            // Verificar que el niño pertenece al usuario
            if (nino == null || nino.getIdRepresentante() != idUsuario) {
                response.sendRedirect(request.getContextPath() + "/dashboard-padre");
                return;
            }

            // Obtener historial completo
            List<Map<String, Object>> historialCompleto = historialDAO.obtenerEsquemaCompletoPorNino(idNino);
            int porcentajeVacunacion = historialDAO.obtenerPorcentajeVacunacion(idNino);

            request.setAttribute("nino", nino);
            request.setAttribute("historialCompleto", historialCompleto);
            request.setAttribute("porcentajeVacunacion", porcentajeVacunacion);

            request.getRequestDispatcher("/WEB-INF/views/certificado-individual.jsp").forward(request, response);
        } else {
            // Mostrar lista de niños para seleccionar certificados
            List<Nino> ninos = ninoDAO.obtenerPorRepresentante(idUsuario);
            request.setAttribute("ninos", ninos);

            request.getRequestDispatcher("/WEB-INF/views/certificados.jsp").forward(request, response);
        }
    }
}
