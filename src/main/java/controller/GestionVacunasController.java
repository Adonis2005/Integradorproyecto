package controller;

import modelDAO.VacunaDAOImpl;
import model.Vacuna;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/vacunas")
public class GestionVacunasController extends HttpServlet {
    private VacunaDAOImpl vacunaDAO;

    @Override
    public void init() throws ServletException {
        vacunaDAO = new VacunaDAOImpl();
    }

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

        String accion = request.getParameter("accion");

        if ("nueva".equals(accion)) {
            request.getRequestDispatcher("/WEB-INF/views/vacuna-form.jsp").forward(request, response);
        } else if ("editar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Vacuna vacuna = vacunaDAO.obtenerPorId(id);
            request.setAttribute("vacuna", vacuna);
            request.setAttribute("accion", "editar");
            request.getRequestDispatcher("/WEB-INF/views/vacuna-form.jsp").forward(request, response);
        } else {
            List<Vacuna> vacunas = vacunaDAO.obtenerTodas();
            request.setAttribute("vacunas", vacunas);
            request.getRequestDispatcher("/WEB-INF/views/gestion-vacunas.jsp").forward(request, response);
        }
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

        String accion = request.getParameter("accion");

        if ("crear".equals(accion)) {
            crearVacuna(request, response);
        } else if ("actualizar".equals(accion)) {
            actualizarVacuna(request, response);
        } else if ("eliminar".equals(accion)) {
            eliminarVacuna(request, response);
        }
    }

    private void crearVacuna(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        String edadRecomendada = request.getParameter("edadRecomendada");
        String dosisTotales = request.getParameter("dosisTotales");

        // Validaciones
        StringBuilder errores = new StringBuilder();

        if (nombre == null || nombre.trim().isEmpty()) {
            errores.append("El nombre es obligatorio. ");
        }
        if (descripcion == null || descripcion.trim().isEmpty()) {
            errores.append("La descripción es obligatoria. ");
        }
        if (edadRecomendada == null || edadRecomendada.trim().isEmpty()) {
            errores.append("La edad recomendada es obligatoria. ");
        }

        if (errores.length() > 0) {
            request.setAttribute("error", errores.toString());
            request.setAttribute("nombre", nombre);
            request.setAttribute("descripcion", descripcion);
            request.setAttribute("edadRecomendada", edadRecomendada);
            request.setAttribute("dosisTotales", dosisTotales);
            request.getRequestDispatcher("/WEB-INF/views/vacuna-form.jsp").forward(request, response);
            return;
        }

        // Crear vacuna
        Vacuna vacuna = new Vacuna();
        vacuna.setNombre(nombre.trim());
        vacuna.setDescripcion(descripcion.trim());
        vacuna.setEdadRecomendada(Integer.parseInt(edadRecomendada.trim()));
        vacuna.setDosisTotales(dosisTotales != null && !dosisTotales.trim().isEmpty() ?
                Integer.parseInt(dosisTotales.trim()) : 1);

        if (vacunaDAO.registrar(vacuna)) {
            response.sendRedirect(request.getContextPath() + "/admin/vacunas?exito=Vacuna creada exitosamente");
        } else {
            request.setAttribute("error", "Error al crear la vacuna. Intente nuevamente.");
            request.getRequestDispatcher("/WEB-INF/views/vacuna-form.jsp").forward(request, response);
        }
    }

    private void actualizarVacuna(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        String edadRecomendada = request.getParameter("edadRecomendada");
        String dosisTotales = request.getParameter("dosisTotales");

        // Validaciones similares a crear
        StringBuilder errores = new StringBuilder();

        if (nombre == null || nombre.trim().isEmpty()) {
            errores.append("El nombre es obligatorio. ");
        }
        if (descripcion == null || descripcion.trim().isEmpty()) {
            errores.append("La descripción es obligatoria. ");
        }
        if (edadRecomendada == null || edadRecomendada.trim().isEmpty()) {
            errores.append("La edad recomendada es obligatoria. ");
        }

        if (errores.length() > 0) {
            request.setAttribute("error", errores.toString());
            Vacuna vacuna = vacunaDAO.obtenerPorId(id);
            request.setAttribute("vacuna", vacuna);
            request.setAttribute("accion", "editar");
            request.getRequestDispatcher("/WEB-INF/views/vacuna-form.jsp").forward(request, response);
            return;
        }

        // Actualizar vacuna
        Vacuna vacuna = vacunaDAO.obtenerPorId(id);
        vacuna.setNombre(nombre.trim());
        vacuna.setDescripcion(descripcion.trim());
        vacuna.setEdadRecomendada(Integer.parseInt(edadRecomendada.trim()));
        vacuna.setDosisTotales(dosisTotales != null && !dosisTotales.trim().isEmpty() ?
                Integer.parseInt(dosisTotales.trim()) : 1);

        if (vacunaDAO.actualizar(vacuna)) {
            response.sendRedirect(request.getContextPath() + "/admin/vacunas?exito=Vacuna actualizada exitosamente");
        } else {
            request.setAttribute("error", "Error al actualizar la vacuna. Intente nuevamente.");
            request.setAttribute("vacuna", vacuna);
            request.setAttribute("accion", "editar");
            request.getRequestDispatcher("/WEB-INF/views/vacuna-form.jsp").forward(request, response);
        }
    }

    private void eliminarVacuna(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        if (vacunaDAO.eliminar(id)) {
            response.sendRedirect(request.getContextPath() + "/admin/vacunas?exito=Vacuna eliminada exitosamente");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/vacunas?error=Error al eliminar la vacuna. Puede estar siendo utilizada.");
        }
    }
}
