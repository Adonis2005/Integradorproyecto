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
import java.util.HashMap;
import java.util.Arrays;

@WebServlet("/informacion-vacunas")
public class InformacionVacunasController extends HttpServlet {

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

        String seccion = request.getParameter("seccion");
        if (seccion == null) {
            seccion = "importancia";
        }

        Map<String, Object> contenido = obtenerContenidoPorSeccion(seccion);

        request.setAttribute("seccion", seccion);
        request.setAttribute("contenido", contenido);

        request.getRequestDispatcher("/WEB-INF/views/informacion-vacunas.jsp").forward(request, response);
    }

    private Map<String, Object> obtenerContenidoPorSeccion(String seccion) {
        Map<String, Object> contenido = new HashMap<>();

        switch (seccion) {
            case "importancia":
                contenido.put("titulo", "¿Por qué son importantes las vacunas?");
                contenido.put("descripcion", "Las vacunas son una de las herramientas más efectivas para prevenir enfermedades infecciosas y proteger la salud pública.");
                contenido.put("puntos", Arrays.asList(
                        "Protegen a tu hijo de enfermedades graves y potencialmente mortales",
                        "Crean inmunidad comunitaria (inmunidad de rebaño)",
                        "Han erradicado enfermedades como la viruela",
                        "Reducen significativamente la mortalidad infantil",
                        "Son seguras y efectivas",
                        "Protegen a personas que no pueden vacunarse por condiciones médicas"
                ));
                break;

            case "enfermedades":
                contenido.put("titulo", "Enfermedades Inmunoprevenibles");
                contenido.put("descripcion", "Conoce las enfermedades que se pueden prevenir con las vacunas del esquema nacional.");
                contenido.put("enfermedades", Arrays.asList(
                        new HashMap<String, String>() {{
                            put("nombre", "Tuberculosis");
                            put("vacuna", "BCG");
                            put("descripcion", "Infección bacteriana que afecta principalmente los pulmones");
                        }},
                        new HashMap<String, String>() {{
                            put("nombre", "Hepatitis B");
                            put("vacuna", "Hepatitis B");
                            put("descripcion", "Infección viral que afecta el hígado");
                        }},
                        new HashMap<String, String>() {{
                            put("nombre", "Difteria");
                            put("vacuna", "Pentavalente");
                            put("descripcion", "Infección bacteriana que afecta garganta y vías respiratorias");
                        }},
                        new HashMap<String, String>() {{
                            put("nombre", "Tétanos");
                            put("vacuna", "Pentavalente");
                            put("descripcion", "Infección bacteriana que causa espasmos musculares");
                        }},
                        new HashMap<String, String>() {{
                            put("nombre", "Tos ferina");
                            put("vacuna", "Pentavalente");
                            put("descripcion", "Infección respiratoria altamente contagiosa");
                        }},
                        new HashMap<String, String>() {{
                            put("nombre", "Poliomielitis");
                            put("vacuna", "IPV/OPV");
                            put("descripcion", "Infección viral que puede causar parálisis");
                        }},
                        new HashMap<String, String>() {{
                            put("nombre", "Sarampión");
                            put("vacuna", "SRP");
                            put("descripcion", "Infección viral altamente contagiosa");
                        }},
                        new HashMap<String, String>() {{
                            put("nombre", "Rubéola");
                            put("vacuna", "SRP");
                            put("descripcion", "Infección viral que puede causar defectos congénitos");
                        }},
                        new HashMap<String, String>() {{
                            put("nombre", "Paperas");
                            put("vacuna", "SRP");
                            put("descripcion", "Infección viral que causa inflamación de glándulas salivales");
                        }}
                ));
                break;

            case "guia":
                contenido.put("titulo", "Guía del Esquema Nacional de Vacunación");
                contenido.put("descripcion", "Calendario completo de vacunación según el Ministerio de Salud Pública del Ecuador.");
                contenido.put("esquema", Arrays.asList(
                        new HashMap<String, String>() {{
                            put("edad", "Recién nacido");
                            put("vacunas", "BCG, Hepatitis B");
                        }},
                        new HashMap<String, String>() {{
                            put("edad", "2 meses");
                            put("vacunas", "Pentavalente 1ra dosis, IPV 1ra dosis, Rotavirus 1ra dosis, Neumococo 1ra dosis");
                        }},
                        new HashMap<String, String>() {{
                            put("edad", "4 meses");
                            put("vacunas", "Pentavalente 2da dosis, IPV 2da dosis, Rotavirus 2da dosis, Neumococo 2da dosis");
                        }},
                        new HashMap<String, String>() {{
                            put("edad", "6 meses");
                            put("vacunas", "Pentavalente 3ra dosis, OPV 1ra dosis, Neumococo 3ra dosis");
                        }},
                        new HashMap<String, String>() {{
                            put("edad", "12 meses");
                            put("vacunas", "SRP 1ra dosis, Varicela");
                        }},
                        new HashMap<String, String>() {{
                            put("edad", "18 meses");
                            put("vacunas", "OPV 2da dosis, DPT 1er refuerzo, SRP 2da dosis");
                        }},
                        new HashMap<String, String>() {{
                            put("edad", "5 años");
                            put("vacunas", "OPV 3ra dosis, DPT 2do refuerzo");
                        }}
                ));
                break;

            default:
                contenido.put("titulo", "Información sobre Vacunas");
                contenido.put("descripcion", "Selecciona una sección para obtener más información.");
                break;
        }

        return contenido;
    }
}
