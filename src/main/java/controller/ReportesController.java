package controller;


import modelDAO.ReporteDAOImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/reportes")
public class ReportesController extends HttpServlet {
    private ReporteDAOImpl reporteDAO;

    @Override
    public void init() throws ServletException {
        reporteDAO = new ReporteDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar autenticación y permisos (médicos y administradores)
        if (idUsuario == null || rol == null || rol == 1) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String tipoReporte = request.getParameter("tipo");

        if (tipoReporte == null) {
            // Mostrar dashboard de reportes
            mostrarDashboardReportes(request, response);
        } else {
            // Generar reporte específico
            generarReporte(request, response, tipoReporte);
        }
    }

    private void mostrarDashboardReportes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Obtener estadísticas generales
        Map<String, Object> estadisticas = reporteDAO.obtenerEstadisticasGenerales();
        request.setAttribute("estadisticas", estadisticas);

        // Obtener cobertura vacunal
        List<Map<String, Object>> coberturaVacunal = reporteDAO.obtenerCoberturaVacunal();
        request.setAttribute("coberturaVacunal", coberturaVacunal);

        // Obtener vacunas más aplicadas
        List<Map<String, Object>> vacunasMasAplicadas = reporteDAO.obtenerReporteVacunasMasAplicadas();
        request.setAttribute("vacunasMasAplicadas", vacunasMasAplicadas);

        // Obtener reporte por edades
        List<Map<String, Object>> reporteEdades = reporteDAO.obtenerReporteEdadesVacunacion();
        request.setAttribute("reporteEdades", reporteEdades);

        request.getRequestDispatcher("/WEB-INF/views/reportes.jsp").forward(request, response);
    }

    private void generarReporte(HttpServletRequest request, HttpServletResponse response, String tipoReporte)
            throws ServletException, IOException {

        String formato = request.getParameter("formato");
        if (formato == null) formato = "html";

        Map<String, String> parametros = new HashMap<>();
        parametros.put("fechaInicio", request.getParameter("fechaInicio"));
        parametros.put("fechaFin", request.getParameter("fechaFin"));

        switch (tipoReporte) {
            case "cobertura":
                List<Map<String, Object>> cobertura = reporteDAO.obtenerCoberturaVacunal();
                request.setAttribute("datosReporte", cobertura);
                request.setAttribute("tituloReporte", "Reporte de Cobertura Vacunal");
                break;

            case "periodo":
                String fechaInicio = parametros.get("fechaInicio");
                String fechaFin = parametros.get("fechaFin");
                if (fechaInicio != null && fechaFin != null) {
                    List<Map<String, Object>> reportePeriodo = reporteDAO.obtenerReporteVacunacionPorPeriodo(fechaInicio, fechaFin);
                    request.setAttribute("datosReporte", reportePeriodo);
                    request.setAttribute("tituloReporte", "Reporte de Vacunación por Período");
                    request.setAttribute("fechaInicio", fechaInicio);
                    request.setAttribute("fechaFin", fechaFin);
                }
                break;

            case "sin-vacunar":
                List<Map<String, Object>> sinVacunar = reporteDAO.obtenerReporteNinosSinVacunar();
                request.setAttribute("datosReporte", sinVacunar);
                request.setAttribute("tituloReporte", "Reporte de Niños con Esquemas Incompletos");
                break;

            case "mas-aplicadas":
                List<Map<String, Object>> masAplicadas = reporteDAO.obtenerReporteVacunasMasAplicadas();
                request.setAttribute("datosReporte", masAplicadas);
                request.setAttribute("tituloReporte", "Reporte de Vacunas Más Aplicadas");
                break;
        }

        if ("pdf".equals(formato)) {
            byte[] pdf = reporteDAO.generarReportePDF(tipoReporte, parametros);
            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=reporte_" + tipoReporte + ".pdf");
            response.getOutputStream().write(pdf);
        } else if ("excel".equals(formato)) {
            byte[] excel = reporteDAO.generarReporteExcel(tipoReporte, parametros);
            response.setContentType("application/vnd.ms-excel");
            response.setHeader("Content-Disposition", "attachment; filename=reporte_" + tipoReporte + ".xls");
            response.getOutputStream().write(excel);
        } else {
            request.getRequestDispatcher("/WEB-INF/views/reporte-detalle.jsp").forward(request, response);
        }
    }
}
