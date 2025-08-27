package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Properties;
import java.io.FileInputStream;
import java.io.FileOutputStream;

@WebServlet("/admin/configuracion")
public class ConfiguracionController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar que sea administrador
        if (idUsuario == null || rol == null || rol != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Cargar configuraciones actuales
        Properties config = new Properties();
        try {
            // En un entorno real, esto vendría de un archivo de configuración
            config.setProperty("sistema.nombre", "Sistema de Vacunación Infantil");
            config.setProperty("sistema.version", "1.0.0");
            config.setProperty("notificaciones.email", "true");
            config.setProperty("notificaciones.sms", "false");
            config.setProperty("backup.automatico", "true");
            config.setProperty("backup.frecuencia", "diario");
            config.setProperty("sesion.timeout", "30");
            config.setProperty("password.longitud_minima", "6");
            config.setProperty("reportes.formato_defecto", "PDF");
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("configuracion", config);
        request.getRequestDispatcher("/WEB-INF/views/configuracion.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        if (idUsuario == null || rol == null || rol != 3) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Guardar configuraciones
        try {
            Properties config = new Properties();
            config.setProperty("sistema.nombre", request.getParameter("sistemaNombre"));
            config.setProperty("notificaciones.email", request.getParameter("notificacionesEmail") != null ? "true" : "false");
            config.setProperty("notificaciones.sms", request.getParameter("notificacionesSms") != null ? "true" : "false");
            config.setProperty("backup.automatico", request.getParameter("backupAutomatico") != null ? "true" : "false");
            config.setProperty("backup.frecuencia", request.getParameter("backupFrecuencia"));
            config.setProperty("sesion.timeout", request.getParameter("sesionTimeout"));
            config.setProperty("password.longitud_minima", request.getParameter("passwordLongitud"));
            config.setProperty("reportes.formato_defecto", request.getParameter("reportesFormato"));

            // En un entorno real, guardarías esto en un archivo o base de datos

            response.sendRedirect(request.getContextPath() + "/admin/configuracion?exito=Configuración guardada exitosamente");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/configuracion?error=Error al guardar la configuración");
        }
    }
}
