package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.*;

@WebServlet("/juego-vacunas")
public class JuegoVacunasController extends HttpServlet {

    @Override
    public void init() throws ServletException {
        // Inicialización del DAO si fuera necesario, aunque en este caso no se usan.
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        Integer rol = (Integer) session.getAttribute("rol");

        // Verificar autenticación y rol de padre
        if (idUsuario == null || rol == null || rol != 1) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String tipoJuego = request.getParameter("tipo");
        if (tipoJuego == null) {
            tipoJuego = "menu";
        }

        switch (tipoJuego) {
            case "quiz":
                prepararQuiz(request);
                break;
            case "memoria":
                prepararJuegoMemoria(request);
                break;
            case "arrastrar":
                prepararJuegoArrastrar(request);
                break;
            default:
                prepararMenu(request);
                break;
        }

        request.setAttribute("tipoJuego", tipoJuego);
        request.getRequestDispatcher("/WEB-INF/views/juego-vacunas.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");

        if (idUsuario == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String accion = request.getParameter("accion");

        if ("evaluar-quiz".equals(accion)) {
            evaluarQuiz(request, response);
        } else if ("guardar-puntuacion".equals(accion)) {
            guardarPuntuacion(request, response);
        } else {
            doGet(request, response);
        }
    }

    private void prepararMenu(HttpServletRequest request) {
        // Estadísticas del usuario (simuladas)
        Map<String, Object> estadisticas = new HashMap<>();
        estadisticas.put("juegosJugados", 15);
        estadisticas.put("puntuacionPromedio", 85);
        estadisticas.put("mejorPuntuacion", 95);
        estadisticas.put("nivelActual", "Experto en Vacunas");

        request.setAttribute("estadisticas", estadisticas);
    }

    private void prepararQuiz(HttpServletRequest request) {
        List<Map<String, Object>> preguntas = new ArrayList<>();

        // Pregunta 1
        Map<String, Object> p1 = new HashMap<>();
        p1.put("id", 1);
        p1.put("pregunta", "¿A qué edad se debe aplicar la primera dosis de la vacuna BCG?");
        p1.put("opciones", Arrays.asList(
                "Al nacer (0-28 días)",
                "A los 2 meses",
                "A los 6 meses",
                "Al año de edad"
        ));
        p1.put("respuestaCorrecta", 0);
        p1.put("explicacion", "La vacuna BCG se aplica al nacer para proteger contra la tuberculosis meníngea y miliar.");
        preguntas.add(p1);

        // Pregunta 2
        Map<String, Object> p2 = new HashMap<>();
        p2.put("id", 2);
        p2.put("pregunta", "¿Cuántas dosis de la vacuna Pentavalente debe recibir un niño?");
        p2.put("opciones", Arrays.asList(
                "2 dosis",
                "3 dosis",
                "4 dosis",
                "5 dosis"
        ));
        p2.put("respuestaCorrecta", 1);
        p2.put("explicacion", "La vacuna Pentavalente se aplica en 3 dosis: a los 2, 4 y 6 meses de edad.");
        preguntas.add(p2);

        // Pregunta 3
        Map<String, Object> p3 = new HashMap<>();
        p3.put("id", 3);
        p3.put("pregunta", "¿Contra qué enfermedades protege la vacuna SRP?");
        p3.put("opciones", Arrays.asList(
                "Sarampión, Rubéola, Poliomielitis",
                "Sarampión, Rubéola, Paperas",
                "Sarampión, Rotavirus, Paperas",
                "Sarampión, Rubéola, Pertussis"
        ));
        p3.put("respuestaCorrecta", 1);
        p3.put("explicacion", "La vacuna SRP protege contra Sarampión, Rubéola y Paperas (Parotiditis).");
        preguntas.add(p3);

        // Pregunta 4
        Map<String, Object> p4 = new HashMap<>();
        p4.put("id", 4);
        p4.put("pregunta", "¿A qué edad se aplica la vacuna contra la Varicela?");
        p4.put("opciones", Arrays.asList(
                "A los 6 meses",
                "A los 12 meses",
                "A los 15 meses",
                "A los 18 meses"
        ));
        p4.put("respuestaCorrecta", 2);
        p4.put("explicacion", "La vacuna contra la Varicela se aplica a los 15 meses de edad.");
        preguntas.add(p4);

        // Pregunta 5
        Map<String, Object> p5 = new HashMap<>();
        p5.put("id", 5);
        p5.put("pregunta", "¿Qué significa que una vacuna sea 'inactivada'?");
        p5.put("opciones", Arrays.asList(
                "Que no funciona correctamente",
                "Que contiene virus o bacterias muertas",
                "Que se aplica por vía oral",
                "Que solo se usa en adultos"
        ));
        p5.put("respuestaCorrecta", 1);
        p5.put("explicacion", "Las vacunas inactivadas contienen virus o bacterias que han sido eliminados, pero mantienen su capacidad de generar inmunidad.");
        preguntas.add(p5);

        request.setAttribute("preguntas", preguntas);
    }

    private void prepararJuegoMemoria(HttpServletRequest request) {
        List<Map<String, String>> cartas = new ArrayList<>();

        // Pares de cartas: vacuna - enfermedad
        String[][] pares = {
                {"BCG", "Tuberculosis"},
                {"Hepatitis B", "Hepatitis B"},
                {"Pentavalente", "Difteria, Tétanos, Pertussis, Hepatitis B, Haemophilus"},
                {"Polio", "Poliomielitis"},
                {"Rotavirus", "Diarrea por Rotavirus"},
                {"Neumococo", "Neumonía, Meningitis"},
                {"SRP", "Sarampión, Rubéola, Paperas"},
                {"Varicela", "Varicela"}
        };

        for (int i = 0; i < pares.length; i++) {
            // Carta de vacuna
            Map<String, String> cartaVacuna = new HashMap<>();
            cartaVacuna.put("id", "v" + i);
            cartaVacuna.put("tipo", "vacuna");
            cartaVacuna.put("contenido", pares[i][0]);
            cartaVacuna.put("par", "e" + i);
            cartas.add(cartaVacuna);

            // Carta de enfermedad
            Map<String, String> cartaEnfermedad = new HashMap<>();
            cartaEnfermedad.put("id", "e" + i);
            cartaEnfermedad.put("tipo", "enfermedad");
            cartaEnfermedad.put("contenido", pares[i][1]);
            cartaEnfermedad.put("par", "v" + i);
            cartas.add(cartaEnfermedad);
        }

        // Mezclar las cartas
        Collections.shuffle(cartas);

        request.setAttribute("cartas", cartas);
    }

    private void prepararJuegoArrastrar(HttpServletRequest request) {
        List<Map<String, String>> vacunas = new ArrayList<>();
        Map<String, String> vacuna1 = new HashMap<>();
        vacuna1.put("id", "bcg");
        vacuna1.put("nombre", "BCG");
        vacuna1.put("descripcion", "Protege contra tuberculosis");
        vacunas.add(vacuna1);

        Map<String, String> vacuna2 = new HashMap<>();
        vacuna2.put("id", "hepatitisb");
        vacuna2.put("nombre", "Hepatitis B");
        vacuna2.put("descripcion", "Protege contra hepatitis B");
        vacunas.add(vacuna2);

        Map<String, String> vacuna3 = new HashMap<>();
        vacuna3.put("id", "pentavalente");
        vacuna3.put("nombre", "Pentavalente");
        vacuna3.put("descripcion", "Protege contra 5 enfermedades");
        vacunas.add(vacuna3);

        Map<String, String> vacuna4 = new HashMap<>();
        vacuna4.put("id", "polio");
        vacuna4.put("nombre", "Polio");
        vacuna4.put("descripcion", "Protege contra poliomielitis");
        vacunas.add(vacuna4);

        Map<String, String> vacuna5 = new HashMap<>();
        vacuna5.put("id", "srp");
        vacuna5.put("nombre", "SRP");
        vacuna5.put("descripcion", "Protege contra sarampión, rubéola y paperas");
        vacunas.add(vacuna5);

        Map<String, String> vacuna6 = new HashMap<>();
        vacuna6.put("id", "varicela");
        vacuna6.put("nombre", "Varicela");
        vacuna6.put("descripcion", "Protege contra varicela");
        vacunas.add(vacuna6);

        List<Map<String, String>> edades = Arrays.asList(
                new HashMap<String, String>() {{ put("id", "reciennacido"); put("edad", "Recién nacido"); put("descripcion", "0-28 días"); }},
                new HashMap<String, String>() {{ put("id", "2meses"); put("edad", "2 meses"); put("descripcion", "8 semanas"); }},
                new HashMap<String, String>() {{ put("id", "4meses"); put("edad", "4 meses"); put("descripcion", "16 semanas"); }},
                new HashMap<String, String>() {{ put("id", "6meses"); put("edad", "6 meses"); put("descripcion", "24 semanas"); }},
                new HashMap<String, String>() {{ put("id", "12meses"); put("edad", "12 meses"); put("descripcion", "1 año"); }},
                new HashMap<String, String>() {{ put("id", "15meses"); put("edad", "15 meses"); put("descripcion", "1 año 3 meses"); }}
        );

        Map<String, String> respuestasCorrectas = new HashMap<>();
        respuestasCorrectas.put("bcg", "reciennacido");
        respuestasCorrectas.put("hepatitisb", "reciennacido");
        respuestasCorrectas.put("pentavalente", "2meses");
        respuestasCorrectas.put("polio", "2meses");
        respuestasCorrectas.put("srp", "12meses");
        respuestasCorrectas.put("varicela", "15meses");

        request.setAttribute("vacunas", vacunas);
        request.setAttribute("edades", edades);
        request.setAttribute("respuestasCorrectas", respuestasCorrectas);
    }

    private void evaluarQuiz(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException { // Agregado throws ServletException

        prepararQuiz(request);
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> preguntas = (List<Map<String, Object>>) request.getAttribute("preguntas");

        int puntuacion = 0;
        int totalPreguntas = preguntas.size();
        List<Map<String, Object>> resultados = new ArrayList<>();

        for (Map<String, Object> pregunta : preguntas) {
            int idPregunta = (Integer) pregunta.get("id");
            String respuestaUsuario = request.getParameter("pregunta_" + idPregunta);
            int respuestaCorrecta = (Integer) pregunta.get("respuestaCorrecta");

            Map<String, Object> resultado = new HashMap<>();
            resultado.put("pregunta", pregunta.get("pregunta"));
            resultado.put("respuestaUsuario", respuestaUsuario != null ? Integer.parseInt(respuestaUsuario) : -1);
            resultado.put("respuestaCorrecta", respuestaCorrecta);
            resultado.put("explicacion", pregunta.get("explicacion"));
            resultado.put("opciones", pregunta.get("opciones"));

            boolean esCorrecta = respuestaUsuario != null && Integer.parseInt(respuestaUsuario) == respuestaCorrecta;
            resultado.put("esCorrecta", esCorrecta);

            if (esCorrecta) {
                puntuacion++;
            }

            resultados.add(resultado);
        }

        double porcentaje = (double) puntuacion / totalPreguntas * 100;

        request.setAttribute("resultados", resultados);
        request.setAttribute("puntuacion", puntuacion);
        request.setAttribute("totalPreguntas", totalPreguntas);
        request.setAttribute("porcentaje", Math.round(porcentaje));
        request.setAttribute("tipoJuego", "resultados");

        request.getRequestDispatcher("/WEB-INF/views/juego-vacunas.jsp").forward(request, response);
    }

    private void guardarPuntuacion(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        // Aquí se podría guardar la puntuación en la base de datos
        String tipoJuego = request.getParameter("tipoJuego");
        String puntuacion = request.getParameter("puntuacion");

        // Simular guardado exitoso
        response.setContentType("application/json");
        response.getWriter().write("{\"success\": true, \"mensaje\": \"Puntuación guardada correctamente\"}");
    }
}