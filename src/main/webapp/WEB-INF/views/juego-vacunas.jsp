<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Juegos Educativos - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .game-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px 0;
            margin-bottom: 30px;
        }
        .game-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            margin-bottom: 20px;
        }
        .game-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .game-icon {
            font-size: 3rem;
            margin-bottom: 20px;
        }
        .quiz-option {
            border: 2px solid #e9ecef;
            border-radius: 10px;
            padding: 15px;
            margin: 10px 0;
            cursor: pointer;
            transition: all 0.3s;
        }
        .quiz-option:hover {
            border-color: #007bff;
            background-color: #f8f9fa;
        }
        .quiz-option.selected {
            border-color: #007bff;
            background-color: #e3f2fd;
        }
        .quiz-option.correct {
            border-color: #28a745;
            background-color: #d4edda;
        }
        .quiz-option.incorrect {
            border-color: #dc3545;
            background-color: #f8d7da;
        }
        .memory-card {
            width: 120px;
            height: 120px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: transform 0.3s;
            margin: 5px;
            font-size: 12px;
            text-align: center;
            position: relative;
        }
        .memory-card.flipped {
            transform: rotateY(180deg);
        }
        .memory-card.matched {
            opacity: 0.6;
            cursor: default;
        }
        .memory-card-front {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .memory-card-back {
            background: white;
            border: 2px solid #ddd;
            color: #333;
        }
        .drag-item {
            border: 2px solid #007bff;
            border-radius: 10px;
            padding: 15px;
            margin: 10px;
            cursor: grab;
            background: white;
            transition: all 0.3s;
        }
        .drag-item:hover {
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .drag-item.dragging {
            opacity: 0.5;
            transform: rotate(5deg);
        }
        .drop-zone {
            border: 3px dashed #ddd;
            border-radius: 10px;
            padding: 20px;
            margin: 10px;
            min-height: 80px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
        }
        .drop-zone.drag-over {
            border-color: #007bff;
            background-color: #f8f9fa;
        }
        .drop-zone.correct {
            border-color: #28a745;
            background-color: #d4edda;
        }
        .drop-zone.incorrect {
            border-color: #dc3545;
            background-color: #f8d7da;
        }
        .progress-ring {
            width: 120px;
            height: 120px;
        }
        .progress-ring-circle {
            stroke: #007bff;
            stroke-width: 8;
            fill: transparent;
            stroke-dasharray: 283;
            stroke-dashoffset: 283;
            transition: stroke-dashoffset 0.5s;
        }
        .stats-card {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            border-radius: 15px;
        }
    </style>
</head>
<body>
Header
<div class="game-header">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h1><i class="fas fa-gamepad me-3"></i>Juegos Educativos sobre Vacunas</h1>
                <p class="lead mb-0">Aprende y evalúa tus conocimientos de manera divertida</p>
            </div>
            <div class="col-md-4 text-end">
                <a href="dashboard-padre" class="btn btn-light">
                    <i class="fas fa-arrow-left me-2"></i>Volver al Dashboard
                </a>
            </div>
        </div>
    </div>
</div>

<div class="container">
    <%
        String tipoJuego = (String) request.getAttribute("tipoJuego");
        if (tipoJuego == null || "menu".equals(tipoJuego)) {
    %>

    Menú Principal
    <div class="row mb-4">
        <div class="col-12">
            <h2 class="text-center mb-4">Elige tu juego favorito</h2>
        </div>
    </div>

    Estadísticas del Usuario
    <%
        Map<String, Object> estadisticas = (Map<String, Object>) request.getAttribute("estadisticas");
        if (estadisticas != null) {
    %>
    <div class="row mb-5">
        <div class="col-md-3">
            <div class="card stats-card text-center">
                <div class="card-body">
                    <i class="fas fa-play-circle fa-2x mb-2"></i>
                    <h4><%= estadisticas.get("juegosJugados") %></h4>
                    <p class="mb-0">Juegos Jugados</p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stats-card text-center">
                <div class="card-body">
                    <i class="fas fa-star fa-2x mb-2"></i>
                    <h4><%= estadisticas.get("puntuacionPromedio") %>%</h4>
                    <p class="mb-0">Puntuación Promedio</p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stats-card text-center">
                <div class="card-body">
                    <i class="fas fa-trophy fa-2x mb-2"></i>
                    <h4><%= estadisticas.get("mejorPuntuacion") %>%</h4>
                    <p class="mb-0">Mejor Puntuación</p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stats-card text-center">
                <div class="card-body">
                    <i class="fas fa-medal fa-2x mb-2"></i>
                    <h6><%= estadisticas.get("nivelActual") %></h6>
                    <p class="mb-0">Nivel Actual</p>
                </div>
            </div>
        </div>
    </div>
    <% } %>

    Opciones de Juegos
    <div class="row">
        <div class="col-md-4">
            <div class="card game-card text-center">
                <div class="card-body p-4">
                    <i class="fas fa-question-circle game-icon text-primary"></i>
                    <h4>Quiz de Vacunas</h4>
                    <p class="text-muted">Responde preguntas sobre el esquema de vacunación y demuestra tus conocimientos.</p>
                    <div class="mb-3">
                        <span class="badge bg-primary">5 preguntas</span>
                        <span class="badge bg-success">Fácil - Medio</span>
                    </div>
                    <a href="juego-vacunas?tipo=quiz" class="btn btn-primary">
                        <i class="fas fa-play me-2"></i>Jugar Quiz
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card game-card text-center">
                <div class="card-body p-4">
                    <i class="fas fa-brain game-icon text-success"></i>
                    <h4>Juego de Memoria</h4>
                    <p class="text-muted">Encuentra las parejas correctas entre vacunas y las enfermedades que previenen.</p>
                    <div class="mb-3">
                        <span class="badge bg-success">16 cartas</span>
                        <span class="badge bg-warning">Medio</span>
                    </div>
                    <a href="juego-vacunas?tipo=memoria" class="btn btn-success">
                        <i class="fas fa-play me-2"></i>Jugar Memoria
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card game-card text-center">
                <div class="card-body p-4">
                    <i class="fas fa-hand-paper game-icon text-warning"></i>
                    <h4>Arrastrar y Soltar</h4>
                    <p class="text-muted">Relaciona cada vacuna con la edad correcta de aplicación según el esquema nacional.</p>
                    <div class="mb-3">
                        <span class="badge bg-warning">6 vacunas</span>
                        <span class="badge bg-info">Medio - Difícil</span>
                    </div>
                    <a href="juego-vacunas?tipo=arrastrar" class="btn btn-warning">
                        <i class="fas fa-play me-2"></i>Jugar Arrastrar
                    </a>
                </div>
            </div>
        </div>
    </div>

    <% } else if ("quiz".equals(tipoJuego)) { %>

    Quiz de Vacunas
    <div class="row">
        <div class="col-lg-8 mx-auto">
            <div class="card game-card">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">
                        <i class="fas fa-question-circle me-2"></i>Quiz de Vacunas
                    </h4>
                    <div class="progress mt-2" style="height: 5px;">
                        <div class="progress-bar bg-light" role="progressbar" style="width: 0%" id="quiz-progress"></div>
                    </div>
                </div>
                <div class="card-body">
                    <form id="quiz-form" method="post" action="juego-vacunas">
                        <input type="hidden" name="accion" value="evaluar-quiz">

                        <%
                            @SuppressWarnings("unchecked")
                            List<Map<String, Object>> preguntas = (List<Map<String, Object>>) request.getAttribute("preguntas");
                            if (preguntas != null) {
                                for (int i = 0; i < preguntas.size(); i++) {
                                    Map<String, Object> pregunta = preguntas.get(i);
                                    @SuppressWarnings("unchecked")
                                    List<String> opciones = (List<String>) pregunta.get("opciones");
                        %>

                        <div class="quiz-question mb-4" data-question="<%= i + 1 %>" style="<%= i == 0 ? "" : "display: none;" %>">
                            <h5 class="mb-3">
                                Pregunta <%= i + 1 %> de <%= preguntas.size() %>
                            </h5>
                            <h6 class="mb-4"><%= pregunta.get("pregunta") %></h6>

                            <% for (int j = 0; j < opciones.size(); j++) { %>
                            <div class="quiz-option" data-option="<%= j %>">
                                <input type="radio" name="pregunta_<%= pregunta.get("id") %>" value="<%= j %>"
                                       id="p<%= pregunta.get("id") %>_<%= j %>" style="display: none;">
                                <label for="p<%= pregunta.get("id") %>_<%= j %>" class="w-100 mb-0">
                                    <strong><%= (char)('A' + j) %>.</strong> <%= opciones.get(j) %>
                                </label>
                            </div>
                            <% } %>
                        </div>

                        <% } %>

                        <div class="d-flex justify-content-between mt-4">
                            <button type="button" class="btn btn-secondary" id="prev-btn" disabled>
                                <i class="fas fa-arrow-left me-2"></i>Anterior
                            </button>
                            <span class="align-self-center">
                                    <span id="current-question">1</span> de <%= preguntas.size() %>
                                </span>
                            <button type="button" class="btn btn-primary" id="next-btn">
                                Siguiente<i class="fas fa-arrow-right ms-2"></i>
                            </button>
                            <button type="submit" class="btn btn-success" id="submit-btn" style="display: none;">
                                <i class="fas fa-check me-2"></i>Finalizar Quiz
                            </button>
                        </div>

                        <% } %>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <% } else if ("memoria".equals(tipoJuego)) { %>

    Juego de Memoria
    <div class="row">
        <div class="col-12">
            <div class="card game-card">
                <div class="card-header bg-success text-white">
                    <div class="row align-items-center">
                        <div class="col-md-6">
                            <h4 class="mb-0">
                                <i class="fas fa-brain me-2"></i>Juego de Memoria
                            </h4>
                        </div>
                        <div class="col-md-6 text-end">
                            <span class="me-3">Movimientos: <span id="moves-count">0</span></span>
                            <span class="me-3">Tiempo: <span id="timer">00:00</span></span>
                            <span>Parejas: <span id="pairs-found">0</span>/8</span>
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    <div class="text-center mb-3">
                        <p class="text-muted">Encuentra las parejas entre vacunas y las enfermedades que previenen</p>
                        <button class="btn btn-outline-success" id="restart-memory">
                            <i class="fas fa-redo me-2"></i>Reiniciar Juego
                        </button>
                    </div>

                    <div class="d-flex flex-wrap justify-content-center" id="memory-board">
                        <%
                            @SuppressWarnings("unchecked")
                            List<Map<String, String>> cartas = (List<Map<String, String>>) request.getAttribute("cartas");
                            if (cartas != null) {
                                for (Map<String, String> carta : cartas) {
                        %>
                        <div class="memory-card memory-card-front"
                             data-id="<%= carta.get("id") %>"
                             data-type="<%= carta.get("tipo") %>"
                             data-pair="<%= carta.get("par") %>">
                            <div class="card-content" style="display: none;">
                                <% if ("vacuna".equals(carta.get("tipo"))) { %>
                                <i class="fas fa-syringe fa-2x mb-2"></i><br>
                                <strong><%= carta.get("contenido") %></strong>
                                <% } else { %>
                                <i class="fas fa-virus fa-2x mb-2"></i><br>
                                <small><%= carta.get("contenido") %></small>
                                <% } %>
                            </div>
                            <div class="card-back">
                                <i class="fas fa-question fa-2x"></i>
                            </div>
                        </div>
                        <% } %>
                        <% } %>
                    </div>

                    <div id="memory-success" class="text-center mt-4" style="display: none;">
                        <div class="alert alert-success">
                            <h4><i class="fas fa-trophy me-2"></i>¡Felicitaciones!</h4>
                            <p>Has completado el juego de memoria en <span id="final-time"></span> con <span id="final-moves"></span> movimientos.</p>
                            <button class="btn btn-success" onclick="guardarPuntuacion('memoria', document.getElementById('final-moves').textContent)">
                                <i class="fas fa-save me-2"></i>Guardar Puntuación
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <% } else if ("arrastrar".equals(tipoJuego)) { %>

    Juego de Arrastrar y Soltar
    <div class="row">
        <div class="col-12">
            <div class="card game-card">
                <div class="card-header bg-warning text-dark">
                    <div class="row align-items-center">
                        <div class="col-md-8">
                            <h4 class="mb-0">
                                <i class="fas fa-hand-paper me-2"></i>Relaciona Vacunas con Edades
                            </h4>
                        </div>
                        <div class="col-md-4 text-end">
                            <span>Correctas: <span id="correct-count">0</span>/6</span>
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    <div class="text-center mb-4">
                        <p class="text-muted">Arrastra cada vacuna a la edad correcta de aplicación según el esquema nacional</p>
                        <button class="btn btn-outline-warning" id="restart-drag">
                            <i class="fas fa-redo me-2"></i>Reiniciar Juego
                        </button>
                    </div>

                    <div class="row">
                        Vacunas para arrastrar
                        <div class="col-md-6">
                            <h5 class="text-center mb-3">Vacunas</h5>
                            <div id="vaccines-container">
                                <%
                                    @SuppressWarnings("unchecked")
                                    List<Map<String, String>> vacunas = (List<Map<String, String>>) request.getAttribute("vacunas");
                                    if (vacunas != null) {
                                        for (Map<String, String> vacuna : vacunas) {
                                %>
                                <div class="drag-item" draggable="true" data-vaccine="<%= vacuna.get("id") %>">
                                    <div class="d-flex align-items-center">
                                        <i class="fas fa-syringe fa-2x me-3 text-primary"></i>
                                        <div>
                                            <strong><%= vacuna.get("nombre") %></strong><br>
                                            <small class="text-muted"><%= vacuna.get("descripcion") %></small>
                                        </div>
                                    </div>
                                </div>
                                <% } %>
                                <% } %>
                            </div>
                        </div>

                        Zonas de edad para soltar
                        <div class="col-md-6">
                            <h5 class="text-center mb-3">Edades de Aplicación</h5>
                            <div id="ages-container">
                                <%
                                    @SuppressWarnings("unchecked")
                                    List<Map<String, String>> edades = (List<Map<String, String>>) request.getAttribute("edades");
                                    if (edades != null) {
                                        for (Map<String, String> edad : edades) {
                                %>
                                <div class="drop-zone" data-age="<%= edad.get("id") %>">
                                    <div class="text-center">
                                        <i class="fas fa-calendar fa-2x mb-2 text-muted"></i><br>
                                        <strong><%= edad.get("edad") %></strong><br>
                                        <small class="text-muted"><%= edad.get("descripcion") %></small>
                                    </div>
                                </div>
                                <% } %>
                                <% } %>
                            </div>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <button class="btn btn-warning" id="check-answers">
                            <i class="fas fa-check me-2"></i>Verificar Respuestas
                        </button>
                    </div>

                    <div id="drag-success" class="text-center mt-4" style="display: none;">
                        <div class="alert alert-success">
                            <h4><i class="fas fa-trophy me-2"></i>¡Excelente!</h4>
                            <p>Has relacionado correctamente todas las vacunas con sus edades de aplicación.</p>
                            <button class="btn btn-success" onclick="guardarPuntuacion('arrastrar', '100')">
                                <i class="fas fa-save me-2"></i>Guardar Puntuación
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    Respuestas correctas (oculto)
    <script>
        const correctAnswers = {
            <%
            @SuppressWarnings("unchecked")
            Map<String, String> respuestasCorrectas = (Map<String, String>) request.getAttribute("respuestasCorrectas");
            if (respuestasCorrectas != null) {
                boolean first = true;
                for (Map.Entry<String, String> entry : respuestasCorrectas.entrySet()) {
                    if (!first) out.print(", ");
                    out.print("'" + entry.getKey() + "': '" + entry.getValue() + "'");
                    first = false;
                }
            }
            %>
        };
    </script>

    <% } else if ("resultados".equals(tipoJuego)) { %>

    Resultados del Quiz
    <div class="row">
        <div class="col-lg-8 mx-auto">
            <div class="card game-card">
                <div class="card-header bg-info text-white text-center">
                    <h4 class="mb-0">
                        <i class="fas fa-chart-line me-2"></i>Resultados del Quiz
                    </h4>
                </div>
                <div class="card-body">
                    <%
                        Integer puntuacion = (Integer) request.getAttribute("puntuacion");
                        Integer totalPreguntas = (Integer) request.getAttribute("totalPreguntas");
                        Integer porcentaje = (Integer) request.getAttribute("porcentaje");
                    %>

                    Puntuación General
                    <div class="text-center mb-4">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="card bg-primary text-white">
                                    <div class="card-body">
                                        <h3><%= puntuacion %>/<%= totalPreguntas %></h3>
                                        <p class="mb-0">Respuestas Correctas</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card bg-<%= porcentaje >= 80 ? "success" : porcentaje >= 60 ? "warning" : "danger" %> text-white">
                                    <div class="card-body">
                                        <h3><%= porcentaje %>%</h3>
                                        <p class="mb-0">Puntuación</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card bg-info text-white">
                                    <div class="card-body">
                                        <h6>
                                            <% if (porcentaje >= 90) { %>
                                            ¡Experto en Vacunas!
                                            <% } else if (porcentaje >= 80) { %>
                                            ¡Muy Bien!
                                            <% } else if (porcentaje >= 60) { %>
                                            Buen Trabajo
                                            <% } else { %>
                                            Sigue Practicando
                                            <% } %>
                                        </h6>
                                        <p class="mb-0">Nivel Alcanzado</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    Revisión de Respuestas
                    <h5 class="mb-3">Revisión de Respuestas</h5>
                    <%
                        @SuppressWarnings("unchecked")
                        List<Map<String, Object>> resultados = (List<Map<String, Object>>) request.getAttribute("resultados");
                        if (resultados != null) {
                            for (int i = 0; i < resultados.size(); i++) {
                                Map<String, Object> resultado = resultados.get(i);
                                Boolean esCorrecta = (Boolean) resultado.get("esCorrecta");
                                @SuppressWarnings("unchecked")
                                List<String> opciones = (List<String>) resultado.get("opciones");
                                Integer respuestaUsuario = (Integer) resultado.get("respuestaUsuario");
                                Integer respuestaCorrecta = (Integer) resultado.get("respuestaCorrecta");
                    %>

                    <div class="card mb-3 border-<%= esCorrecta ? "success" : "danger" %>">
                        <div class="card-header bg-<%= esCorrecta ? "success" : "danger" %> text-white">
                            <div class="d-flex justify-content-between align-items-center">
                                <span>Pregunta <%= i + 1 %></span>
                                <span>
                                        <i class="fas fa-<%= esCorrecta ? "check" : "times" %> me-2"></i>
                                        <%= esCorrecta ? "Correcta" : "Incorrecta" %>
                                    </span>
                            </div>
                        </div>
                        <div class="card-body">
                            <h6><%= resultado.get("pregunta") %></h6>

                            <div class="row mt-3">
                                <% for (int j = 0; j < opciones.size(); j++) { %>
                                <div class="col-12 mb-2">
                                    <div class="quiz-option
                                            <%= j == respuestaCorrecta ? "correct" : "" %>
                                            <%= j == respuestaUsuario && !esCorrecta ? "incorrect" : "" %>">
                                        <strong><%= (char)('A' + j) %>.</strong> <%= opciones.get(j) %>
                                        <% if (j == respuestaCorrecta) { %>
                                        <i class="fas fa-check text-success float-end"></i>
                                        <% } else if (j == respuestaUsuario && !esCorrecta) { %>
                                        <i class="fas fa-times text-danger float-end"></i>
                                        <% } %>
                                    </div>
                                </div>
                                <% } %>
                            </div>

                            <div class="alert alert-info mt-3">
                                <strong>Explicación:</strong> <%= resultado.get("explicacion") %>
                            </div>
                        </div>
                    </div>

                    <% } %>
                    <% } %>

                    <div class="text-center mt-4">
                        <button class="btn btn-success me-2" onclick="guardarPuntuacion('quiz', '<%= porcentaje %>')">
                            <i class="fas fa-save me-2"></i>Guardar Puntuación
                        </button>
                        <a href="juego-vacunas?tipo=quiz" class="btn btn-primary me-2">
                            <i class="fas fa-redo me-2"></i>Jugar de Nuevo
                        </a>
                        <a href="juego-vacunas" class="btn btn-outline-secondary">
                            <i class="fas fa-home me-2"></i>Menú Principal
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <% } %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Quiz functionality
    let currentQuestion = 0;
    const totalQuestions = document.querySelectorAll('.quiz-question').length;

    function showQuestion(index) {
        document.querySelectorAll('.quiz-question').forEach((q, i) => {
            q.style.display = i === index ? 'block' : 'none';
        });

        document.getElementById('current-question').textContent = index + 1;
        document.getElementById('prev-btn').disabled = index === 0;

        if (index === totalQuestions - 1) {
            document.getElementById('next-btn').style.display = 'none';
            document.getElementById('submit-btn').style.display = 'inline-block';
        } else {
            document.getElementById('next-btn').style.display = 'inline-block';
            document.getElementById('submit-btn').style.display = 'none';
        }

        // Update progress
        const progress = ((index + 1) / totalQuestions) * 100;
        document.getElementById('quiz-progress').style.width = progress + '%';
    }

    // Quiz option selection
    document.querySelectorAll('.quiz-option').forEach(option => {
        option.addEventListener('click', function() {
            const question = this.closest('.quiz-question');
            question.querySelectorAll('.quiz-option').forEach(opt => opt.classList.remove('selected'));
            this.classList.add('selected');
            this.querySelector('input[type="radio"]').checked = true;
        });
    });

    // Quiz navigation
    document.getElementById('next-btn')?.addEventListener('click', function() {
        if (currentQuestion < totalQuestions - 1) {
            currentQuestion++;
            showQuestion(currentQuestion);
        }
    });

    document.getElementById('prev-btn')?.addEventListener('click', function() {
        if (currentQuestion > 0) {
            currentQuestion--;
            showQuestion(currentQuestion);
        }
    });

    // Memory game functionality
    let memoryCards = [];
    let flippedCards = [];
    let moves = 0;
    let pairs = 0;
    let gameTimer;
    let startTime;

    function initMemoryGame() {
        memoryCards = document.querySelectorAll('.memory-card');
        flippedCards = [];
        moves = 0;
        pairs = 0;

        memoryCards.forEach(card => {
            card.classList.remove('flipped', 'matched');
            card.addEventListener('click', flipCard);
        });

        startTime = Date.now();
        gameTimer = setInterval(updateTimer, 1000);
    }

    function flipCard() {
        if (this.classList.contains('flipped') || this.classList.contains('matched') || flippedCards.length === 2) {
            return;
        }

        this.classList.add('flipped');
        this.querySelector('.card-content').style.display = 'block';
        this.querySelector('.card-back').style.display = 'none';
        flippedCards.push(this);

        if (flippedCards.length === 2) {
            moves++;
            document.getElementById('moves-count').textContent = moves;
            setTimeout(checkMatch, 1000);
        }
    }

    function checkMatch() {
        const [card1, card2] = flippedCards;

        if (card1.dataset.pair === card2.dataset.id) {
            card1.classList.add('matched');
            card2.classList.add('matched');
            pairs++;
            document.getElementById('pairs-found').textContent = pairs;

            if (pairs === 8) {
                clearInterval(gameTimer);
                document.getElementById('memory-success').style.display = 'block';
                document.getElementById('final-moves').textContent = moves;
                document.getElementById('final-time').textContent = document.getElementById('timer').textContent;
            }
        } else {
            card1.classList.remove('flipped');
            card2.classList.remove('flipped');
            card1.querySelector('.card-content').style.display = 'none';
            card1.querySelector('.card-back').style.display = 'block';
            card2.querySelector('.card-content').style.display = 'none';
            card2.querySelector('.card-back').style.display = 'block';
        }

        flippedCards = [];
    }

    function updateTimer() {
        const elapsed = Math.floor((Date.now() - startTime) / 1000);
        const minutes = Math.floor(elapsed / 60);
        const seconds = elapsed % 60;
        document.getElementById('timer').textContent =
            `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
    }

    document.getElementById('restart-memory')?.addEventListener('click', function() {
        clearInterval(gameTimer);
        document.getElementById('memory-success').style.display = 'none';
        initMemoryGame();
    });

    // Drag and drop functionality
    let draggedElement = null;
    let correctCount = 0;

    function initDragAndDrop() {
        const dragItems = document.querySelectorAll('.drag-item');
        const dropZones = document.querySelectorAll('.drop-zone');

        dragItems.forEach(item => {
            item.addEventListener('dragstart', function(e) {
                draggedElement = this;
                this.classList.add('dragging');
            });

            item.addEventListener('dragend', function() {
                this.classList.remove('dragging');
            });
        });

        dropZones.forEach(zone => {
            zone.addEventListener('dragover', function(e) {
                e.preventDefault();
                this.classList.add('drag-over');
            });

            zone.addEventListener('dragleave', function() {
                this.classList.remove('drag-over');
            });

            zone.addEventListener('drop', function(e) {
                e.preventDefault();
                this.classList.remove('drag-over');

                if (draggedElement) {
                    this.appendChild(draggedElement);
                    draggedElement = null;
                }
            });
        });
    }

    document.getElementById('check-answers')?.addEventListener('click', function() {
        const dropZones = document.querySelectorAll('.drop-zone');
        correctCount = 0;

        dropZones.forEach(zone => {
            zone.classList.remove('correct', 'incorrect');
            const vaccine = zone.querySelector('.drag-item');

            if (vaccine) {
                const vaccineId = vaccine.dataset.vaccine;
                const ageId = zone.dataset.age;

                if (correctAnswers[vaccineId] === ageId) {
                    zone.classList.add('correct');
                    correctCount++;
                } else {
                    zone.classList.add('incorrect');
                }
            }
        });

        document.getElementById('correct-count').textContent = correctCount;

        if (correctCount === 6) {
            document.getElementById('drag-success').style.display = 'block';
        }
    });

    document.getElementById('restart-drag')?.addEventListener('click', function() {
        const vaccinesContainer = document.getElementById('vaccines-container');
        const dragItems = document.querySelectorAll('.drag-item');
        const dropZones = document.querySelectorAll('.drop-zone');

        dropZones.forEach(zone => {
            zone.classList.remove('correct', 'incorrect');
        });

        dragItems.forEach(item => {
            vaccinesContainer.appendChild(item);
        });

        correctCount = 0;
        document.getElementById('correct-count').textContent = correctCount;
        document.getElementById('drag-success').style.display = 'none';
    });

    // Initialize games
    if (document.querySelector('.memory-card')) {
        initMemoryGame();
    }

    if (document.querySelector('.drag-item')) {
        initDragAndDrop();
    }

    // Save score function
    function guardarPuntuacion(tipoJuego, puntuacion) {
        fetch('juego-vacunas', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `accion=guardar-puntuacion&tipoJuego=${tipoJuego}&puntuacion=${puntuacion}`
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert('¡Puntuación guardada correctamente!');
                }
            })
            .catch(error => {
                console.error('Error:', error);
            });
    }
</script>
</body>
</html>
