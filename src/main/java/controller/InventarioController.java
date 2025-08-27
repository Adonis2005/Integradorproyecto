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
import java.util.Map;
import java.util.HashMap;

@WebServlet("/inventario")
public class InventarioController extends HttpServlet {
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

        // Verificar que sea médico o administrador
        if (idUsuario == null || rol == null || (rol != 2 && rol != 3)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Obtener inventario de vacunas
        List<Vacuna> vacunas = vacunaDAO.obtenerTodas();

        // Simular datos de inventario (en implementación real vendría de BD)
        Map<Integer, Map<String, Object>> inventario = new HashMap<>();
        for (Vacuna vacuna : vacunas) {
            Map<String, Object> stock = new HashMap<>();
            stock.put("disponibles", (int)(Math.random() * 100) + 10);
            stock.put("reservadas", (int)(Math.random() * 20));
            stock.put("vencidas", (int)(Math.random() * 5));
            stock.put("proximasVencer", (int)(Math.random() * 15));
            inventario.put(vacuna.getIdVacuna(), stock);
        }

        request.setAttribute("vacunas", vacunas);
        request.setAttribute("inventario", inventario);

        request.getRequestDispatcher("/WEB-INF/views/inventario.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        if (idUsuario == null || rol == null || (rol != 2 && rol != 3)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String accion = request.getParameter("accion");

        if ("actualizar".equals(accion)) {
            // En implementación real, actualizaría el inventario en BD
            request.setAttribute("exito", "Inventario actualizado correctamente.");
        }

        doGet(request, response);
    }
}
