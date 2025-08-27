package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Arrays;

@WebServlet("/centros-vacunacion")
public class CentrosVacunacionController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar autenticación
        if (idUsuario == null || rol == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Obtener centros de salud del Centro Histórico de Quito
        List<Map<String, Object>> centrosSalud = obtenerCentrosSaludCompletos();

        // Obtener información adicional
        Map<String, Object> infoAdicional = obtenerInformacionAdicional();

        request.setAttribute("centrosSalud", centrosSalud);
        request.setAttribute("infoAdicional", infoAdicional);

        request.getRequestDispatcher("/WEB-INF/views/centros-vacunacion.jsp").forward(request, response);
    }

    private List<Map<String, Object>> obtenerCentrosSaludCompletos() {
        List<Map<String, Object>> centros = new ArrayList<>();

        // Centro de Salud La Merced
        Map<String, Object> laMerced = new HashMap<>();
        laMerced.put("id", 1);
        laMerced.put("nombre", "Centro de Salud La Merced");
        laMerced.put("direccion", "Calle Cuenca y Chile, Centro Histórico");
        laMerced.put("telefono", "02-295-1234");
        laMerced.put("lat", -0.2201);
        laMerced.put("lng", -78.5123);
        laMerced.put("horario", "Lunes a Viernes: 7:00 AM - 4:00 PM");
        laMerced.put("servicios", Arrays.asList("Vacunación infantil", "Vacunación adultos", "Control de niño sano", "Consulta médica"));
        laMerced.put("responsable", "Dra. María González");
        laMerced.put("email", "lamerced.salud@quito.gob.ec");
        laMerced.put("tipo", "Centro de Salud Tipo A");
        centros.add(laMerced);

        // Centro de Salud San Roque
        Map<String, Object> sanRoque = new HashMap<>();
        sanRoque.put("id", 2);
        sanRoque.put("nombre", "Centro de Salud San Roque");
        sanRoque.put("direccion", "Plaza San Roque, Centro Histórico");
        sanRoque.put("telefono", "02-295-5678");
        sanRoque.put("lat", -0.2189);
        sanRoque.put("lng", -78.5145);
        sanRoque.put("horario", "Lunes a Viernes: 7:30 AM - 3:30 PM");
        sanRoque.put("servicios", Arrays.asList("Vacunación infantil", "Inmunizaciones", "Medicina preventiva", "Atención primaria"));
        sanRoque.put("responsable", "Dr. Carlos Mendoza");
        sanRoque.put("email", "sanroque.salud@quito.gob.ec");
        sanRoque.put("tipo", "Centro de Salud Tipo A");
        centros.add(sanRoque);

        // Centro de Salud El Placer
        Map<String, Object> elPlacer = new HashMap<>();
        elPlacer.put("id", 3);
        elPlacer.put("nombre", "Centro de Salud El Placer");
        elPlacer.put("direccion", "Calle Rocafuerte y García Moreno");
        elPlacer.put("telefono", "02-295-9012");
        elPlacer.put("lat", -0.2234);
        elPlacer.put("lng", -78.5167);
        elPlacer.put("horario", "Lunes a Viernes: 8:00 AM - 4:00 PM");
        elPlacer.put("servicios", Arrays.asList("Vacunación", "Pediatría", "Medicina general", "Odontología"));
        elPlacer.put("responsable", "Dra. Ana Rodríguez");
        elPlacer.put("email", "elplacer.salud@quito.gob.ec");
        elPlacer.put("tipo", "Centro de Salud Tipo B");
        centros.add(elPlacer);

        // Centro de Salud San Marcos
        Map<String, Object> sanMarcos = new HashMap<>();
        sanMarcos.put("id", 4);
        sanMarcos.put("nombre", "Centro de Salud San Marcos");
        sanMarcos.put("direccion", "Plaza San Marcos, Centro Histórico");
        sanMarcos.put("telefono", "02-295-3456");
        sanMarcos.put("lat", -0.2156);
        sanMarcos.put("lng", -78.5134);
        sanMarcos.put("horario", "Lunes a Viernes: 7:00 AM - 3:00 PM");
        sanMarcos.put("servicios", Arrays.asList("Vacunación infantil", "Control prenatal", "Planificación familiar", "Medicina preventiva"));
        sanMarcos.put("responsable", "Dr. Luis Herrera");
        sanMarcos.put("email", "sanmarcos.salud@quito.gob.ec");
        sanMarcos.put("tipo", "Centro de Salud Tipo A");
        centros.add(sanMarcos);

        // Centro de Salud La Loma
        Map<String, Object> laLoma = new HashMap<>();
        laLoma.put("id", 5);
        laLoma.put("nombre", "Centro de Salud La Loma");
        laLoma.put("direccion", "Calle Imbabura y Loja");
        laLoma.put("telefono", "02-295-7890");
        laLoma.put("lat", -0.2178);
        laLoma.put("lng", -78.5089);
        laLoma.put("horario", "Lunes a Viernes: 8:00 AM - 4:30 PM");
        laLoma.put("servicios", Arrays.asList("Vacunación", "Medicina familiar", "Emergencias menores", "Laboratorio clínico"));
        laLoma.put("responsable", "Dra. Patricia Silva");
        laLoma.put("email", "laloma.salud@quito.gob.ec");
        laLoma.put("tipo", "Centro de Salud Tipo B");
        centros.add(laLoma);

        // Hospital San Juan de Dios
        Map<String, Object> sanJuan = new HashMap<>();
        sanJuan.put("id", 6);
        sanJuan.put("nombre", "Hospital San Juan de Dios");
        sanJuan.put("direccion", "Calle Rocafuerte y García Moreno");
        sanJuan.put("telefono", "02-295-8888");
        sanJuan.put("lat", -0.2198);
        sanJuan.put("lng", -78.5156);
        sanJuan.put("horario", "24 horas - Emergencias / Vacunación: 8:00 AM - 2:00 PM");
        sanJuan.put("servicios", Arrays.asList("Vacunación especializada", "Pediatría", "Emergencias", "Hospitalización"));
        sanJuan.put("responsable", "Dr. Roberto Vásquez");
        sanJuan.put("email", "sanjuan.hospital@msp.gob.ec");
        sanJuan.put("tipo", "Hospital Básico");
        centros.add(sanJuan);

        return centros;
    }

    private Map<String, Object> obtenerInformacionAdicional() {
        Map<String, Object> info = new HashMap<>();

        info.put("totalCentros", 6);
        info.put("cobertura", "Centro Histórico de Quito");
        info.put("poblacionAtendida", "Aproximadamente 45,000 habitantes");

        // Vacunas disponibles
        List<String> vacunasDisponibles = Arrays.asList(
                "BCG (Tuberculosis)",
                "Hepatitis B",
                "Pentavalente (DPT + HiB + Hepatitis B)",
                "Polio (IPV/OPV)",
                "Rotavirus",
                "Neumococo",
                "SRP (Sarampión, Rubéola, Paperas)",
                "Varicela",
                "Hepatitis A",
                "Fiebre Amarilla",
                "DT (Difteria, Tétanos)"
        );
        info.put("vacunasDisponibles", vacunasDisponibles);

        // Requisitos para vacunación
        List<String> requisitos = Arrays.asList(
                "Cédula de identidad del niño/a (si tiene)",
                "Cédula de identidad del padre/madre o representante",
                "Carnet de vacunación (si tiene)",
                "Certificado de nacido vivo (para recién nacidos)"
        );
        info.put("requisitos", requisitos);

        // Recomendaciones
        List<String> recomendaciones = Arrays.asList(
                "Llegar 30 minutos antes de la cita",
                "Traer el carnet de vacunación actualizado",
                "Informar sobre alergias o reacciones previas",
                "El niño debe estar en buen estado de salud",
                "Mantener al niño hidratado después de la vacuna"
        );
        info.put("recomendaciones", recomendaciones);

        return info;
    }
}
