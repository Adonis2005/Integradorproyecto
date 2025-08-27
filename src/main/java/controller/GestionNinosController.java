package controller;


import interfaces.NinoDAO;
import modelDAO.NinoDAOImpl;
import model.Nino;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import java.util.regex.Pattern;

@WebServlet("/gestion-ninos")
public class GestionNinosController extends HttpServlet {
    private NinoDAO ninoDAO;
    private static final Pattern CEDULA_PATTERN = Pattern.compile("^[0-9]{10}$");

    @Override
    public void init() throws ServletException {
        ninoDAO = new NinoDAOImpl();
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

        String accion = request.getParameter("accion");

        if ("editar".equals(accion)) {
            int idNino = Integer.parseInt(request.getParameter("id"));
            Nino nino = ninoDAO.obtenerPorId(idNino);

            // Verificar que el padre solo pueda editar sus propios hijos
            if (rol == 1 && nino.getIdRepresentante() != idUsuario) {
                response.sendRedirect(request.getContextPath() + "/dashboard-padre");
                return;
            }

            request.setAttribute("nino", nino);
            request.setAttribute("accion", "editar");
        }

        // Obtener lista de niños según el rol
        List<Nino> ninos;
        if (rol == 1) { // Padre
            ninos = ninoDAO.obtenerPorRepresentante(idUsuario);
        } else { // Médico o Admin
            ninos = ninoDAO.obtenerTodos();
        }

        request.setAttribute("ninos", ninos);
        request.getRequestDispatcher("/WEB-INF/views/gestion-ninos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        if (idUsuario == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String accion = request.getParameter("accion");

        if ("registrar".equals(accion)) {
            registrarNino(request, response, idUsuario, rol);
        } else if ("actualizar".equals(accion)) {
            actualizarNino(request, response, idUsuario, rol);
        } else if ("eliminar".equals(accion)) {
            eliminarNino(request, response, idUsuario, rol);
        }
    }

    private void registrarNino(HttpServletRequest request, HttpServletResponse response,
                               int idUsuario, int rol) throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String cedula = request.getParameter("cedula");
        String fechaNacimientoStr = request.getParameter("fechaNacimiento");
        String genero = request.getParameter("genero");

        // Validaciones
        StringBuilder errores = new StringBuilder();

        if (nombre == null || nombre.trim().isEmpty()) {
            errores.append("El nombre es obligatorio. ");
        }

        if (apellido == null || apellido.trim().isEmpty()) {
            errores.append("El apellido es obligatorio. ");
        }

        if (cedula == null || !CEDULA_PATTERN.matcher(cedula).matches()) {
            errores.append("La cédula debe tener 10 dígitos. ");
        }

        if (fechaNacimientoStr == null || fechaNacimientoStr.trim().isEmpty()) {
            errores.append("La fecha de nacimiento es obligatoria. ");
        }

        if (genero == null || (!genero.equals("M") && !genero.equals("F"))) {
            errores.append("Debe seleccionar el género. ");
        }

        // Verificar si ya existe la cédula
        if (ninoDAO.existeCedula(cedula)) {
            errores.append("Ya existe un niño registrado con esta cédula. ");
        }

        if (errores.length() > 0) {
            request.setAttribute("error", errores.toString());
            request.setAttribute("nombre", nombre);
            request.setAttribute("apellido", apellido);
            request.setAttribute("cedula", cedula);
            request.setAttribute("fechaNacimiento", fechaNacimientoStr);
            request.setAttribute("genero", genero);
            doGet(request, response);
            return;
        }

        // Crear niño
        Nino nino = new Nino();
        nino.setNombre(nombre.trim());
        nino.setApellido(apellido.trim());
        nino.setCedula(cedula.trim());
        nino.setFechaNacimiento(Date.valueOf(fechaNacimientoStr));
        nino.setGenero(genero);
        nino.setIdRepresentante(idUsuario);

        if (ninoDAO.registrar(nino)) {
            request.setAttribute("exito", "Niño registrado exitosamente.");
        } else {
            request.setAttribute("error", "Error al registrar el niño. Intente nuevamente.");
        }

        doGet(request, response);
    }

    private void actualizarNino(HttpServletRequest request, HttpServletResponse response,
                                int idUsuario, int rol) throws ServletException, IOException {

        int idNino = Integer.parseInt(request.getParameter("idNino"));
        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String cedula = request.getParameter("cedula");
        String fechaNacimientoStr = request.getParameter("fechaNacimiento");
        String genero = request.getParameter("genero");

        // Verificar permisos
        Nino ninoExistente = ninoDAO.obtenerPorId(idNino);
        if (rol == 1 && ninoExistente.getIdRepresentante() != idUsuario) {
            response.sendRedirect(request.getContextPath() + "/dashboard-padre");
            return;
        }

        // Validaciones similares al registro
        StringBuilder errores = new StringBuilder();

        if (nombre == null || nombre.trim().isEmpty()) {
            errores.append("El nombre es obligatorio. ");
        }

        if (apellido == null || apellido.trim().isEmpty()) {
            errores.append("El apellido es obligatorio. ");
        }

        if (cedula == null || !CEDULA_PATTERN.matcher(cedula).matches()) {
            errores.append("La cédula debe tener 10 dígitos. ");
        }

        if (fechaNacimientoStr == null || fechaNacimientoStr.trim().isEmpty()) {
            errores.append("La fecha de nacimiento es obligatoria. ");
        }

        if (genero == null || (!genero.equals("M") && !genero.equals("F"))) {
            errores.append("Debe seleccionar el género. ");
        }

        if (errores.length() > 0) {
            request.setAttribute("error", errores.toString());
            doGet(request, response);
            return;
        }

        // Actualizar niño
        Nino nino = new Nino();
        nino.setIdNino(idNino);
        nino.setNombre(nombre.trim());
        nino.setApellido(apellido.trim());
        nino.setCedula(cedula.trim());
        nino.setFechaNacimiento(Date.valueOf(fechaNacimientoStr));
        nino.setGenero(genero);
        nino.setIdRepresentante(ninoExistente.getIdRepresentante());

        if (ninoDAO.actualizar(nino)) {
            request.setAttribute("exito", "Información del niño actualizada exitosamente.");
        } else {
            request.setAttribute("error", "Error al actualizar la información. Intente nuevamente.");
        }

        doGet(request, response);
    }

    private void eliminarNino(HttpServletRequest request, HttpServletResponse response,
                              int idUsuario, int rol) throws ServletException, IOException {

        int idNino = Integer.parseInt(request.getParameter("idNino"));

        // Verificar permisos
        Nino nino = ninoDAO.obtenerPorId(idNino);
        if (rol == 1 && nino.getIdRepresentante() != idUsuario) {
            response.sendRedirect(request.getContextPath() + "/dashboard-padre");
            return;
        }

        if (ninoDAO.eliminar(idNino)) {
            request.setAttribute("exito", "Niño eliminado exitosamente.");
        } else {
            request.setAttribute("error", "Error al eliminar el niño. Puede tener vacunaciones registradas.");
        }

        doGet(request, response);
    }
}
