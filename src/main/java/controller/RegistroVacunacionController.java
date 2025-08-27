package controller;

import modelDAO.HistorialVacunacionDAOImpl;
import modelDAO.NinoDAOImpl;
import modelDAO.VacunaDAOImpl;
import model.HistorialVacunacion;
import model.Nino;
import model.Vacuna;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/registro-vacunacion")
public class RegistroVacunacionController extends HttpServlet {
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

        // Verificar autenticación y permisos (solo médicos pueden registrar vacunas)
        if (idUsuario == null || rol == null || rol != 2) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Obtener listas para los formularios
        List<Nino> ninos = ninoDAO.obtenerTodos();
        List<Vacuna> vacunas = vacunaDAO.obtenerTodas();

        request.setAttribute("ninos", ninos);
        request.setAttribute("vacunas", vacunas);

        request.getRequestDispatcher("/WEB-INF/views/registro-vacunacion.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        if (idUsuario == null || rol == null || rol != 2) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String accion = request.getParameter("accion");

        if ("registrar".equals(accion)) {
            registrarVacunacion(request, response, idUsuario);
        }
    }

    private void registrarVacunacion(HttpServletRequest request, HttpServletResponse response,
                                     int idUsuario) throws ServletException, IOException {

        String idNinoStr = request.getParameter("idNino");
        String idVacunaStr = request.getParameter("idVacuna");
        String fechaAplicacionStr = request.getParameter("fechaAplicacion");
        String lote = request.getParameter("lote");
        String dosisStr = request.getParameter("dosis");
        String observaciones = request.getParameter("observaciones");

        // Validaciones
        StringBuilder errores = new StringBuilder();

        if (idNinoStr == null || idNinoStr.trim().isEmpty()) {
            errores.append("Debe seleccionar un niño. ");
        }

        if (idVacunaStr == null || idVacunaStr.trim().isEmpty()) {
            errores.append("Debe seleccionar una vacuna. ");
        }

        if (fechaAplicacionStr == null || fechaAplicacionStr.trim().isEmpty()) {
            errores.append("La fecha de aplicación es obligatoria. ");
        }

        if (lote == null || lote.trim().isEmpty()) {
            errores.append("El lote es obligatorio. ");
        }

        if (dosisStr == null || dosisStr.trim().isEmpty()) {
            errores.append("El número de dosis es obligatorio. ");
        }

        // Validar que la fecha no sea futura
        try {
            Date fechaAplicacion = Date.valueOf(fechaAplicacionStr);
            Date hoy = new Date(System.currentTimeMillis());
            if (fechaAplicacion.after(hoy)) {
                errores.append("La fecha de aplicación no puede ser futura. ");
            }
        } catch (IllegalArgumentException e) {
            errores.append("Formato de fecha inválido. ");
        }

        if (errores.length() > 0) {
            request.setAttribute("error", errores.toString());
            request.setAttribute("idNino", idNinoStr);
            request.setAttribute("idVacuna", idVacunaStr);
            request.setAttribute("fechaAplicacion", fechaAplicacionStr);
            request.setAttribute("lote", lote);
            request.setAttribute("dosis", dosisStr);
            request.setAttribute("observaciones", observaciones);
            doGet(request, response);
            return;
        }

        // Crear registro de vacunación
        HistorialVacunacion historial = new HistorialVacunacion();
        historial.setIdNino(Integer.parseInt(idNinoStr));
        historial.setIdVacuna(Integer.parseInt(idVacunaStr));
        historial.setFechaAplicacion(Date.valueOf(fechaAplicacionStr));
        historial.setLote(lote.trim());
        historial.setDosis(Integer.parseInt(dosisStr));
        historial.setObservaciones(observaciones != null ? observaciones.trim() : "");
        historial.setIdMedico(idUsuario);

        if (historialDAO.registrar(historial)) {
            request.setAttribute("exito", "Vacunación registrada exitosamente.");
        } else {
            request.setAttribute("error", "Error al registrar la vacunación. Intente nuevamente.");
        }

        doGet(request, response);
    }
}
