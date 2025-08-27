<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page import="model.Nino" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>¡HOLA ${sessionScope.nombre}! - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .card-nino {
            border-left: 4px solid #28a745;
            transition: transform 0.2s;
            margin-bottom: 20px;
        }
        .card-nino:hover {
            transform: translateY(-2px);
        }
        .progress-circle {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            color: white;
            font-size: 18px;
        }
        .progress-high { background-color: #28a745; }
        .progress-medium { background-color: #ffc107; }
        .progress-low { background-color: #dc3545; }
        .calendario {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .dia-calendario {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #ddd;
            cursor: pointer;
            position: relative;
        }
        .dia-evento {
            background-color: #007bff;
            color: white;
            border-radius: 50%;
        }
        .alerta-critica { border-left: 4px solid #dc3545; }
        .alerta-alta { border-left: 4px solid #ffc107; }
        .alerta-media { border-left: 4px solid #17a2b8; }
        .info-section {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            border-radius: 15px;
            padding: 20px;
            margin: 20px 0;
        }
        .centro-salud-card {
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 15px;
            margin: 10px 0;
            transition: box-shadow 0.2s;
        }
        .centro-salud-card:hover {
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        Sidebar
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <i class="fas fa-user-circle fa-3x mb-2"></i>
                    <h5>${sessionScope.nombre} ${sessionScope.apellido}</h5>
                    <small>Padre/Representante</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="dashboard-padre">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i>Mis Hijos
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="historial-vacunacion">
                            <i class="fas fa-syringe me-2"></i>Esquema de Vacunación
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="alertas">
                            <i class="fas fa-bell me-2"></i>Alertas y Recordatorios
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="certificados">
                            <i class="fas fa-certificate me-2"></i>Descargar Certificados
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="centros-vacunacion">
                            <i class="fas fa-map-marker-alt me-2"></i>Centros de Vacunación
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="informacion-vacunas">
                            <i class="fas fa-info-circle me-2"></i>Más Información
                        </a>
                    </li>
                    <li class="nav-item mt-3">
                        <a class="nav-link text-white" href="logout">
                            <i class="fas fa-sign-out-alt me-2"></i>Cerrar Sesión
                        </a>
                    </li>
                </ul>
            </div>
        </nav>

        Main content
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">
                    <i class="fas fa-home me-2"></i>¡HOLA ${sessionScope.nombre}!
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <a href="gestion-ninos" class="btn btn-primary">
                            <i class="fas fa-plus me-2"></i>Registrar Hijo
                        </a>
                    </div>
                </div>
            </div>

            Estadísticas generales
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card text-white bg-primary">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4>${totalNinos}</h4>
                                    <p class="card-text">Hijos Registrados</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-child fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-success">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4>${promedioVacunacion}%</h4>
                                    <p class="card-text">Vacunación Promedio</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-syringe fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-warning">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4>${totalVacunasPendientes}</h4>
                                    <p class="card-text">Vacunas Pendientes</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-exclamation-triangle fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-info">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4>${totalProximasCitas}</h4>
                                    <p class="card-text">Próximas Citas</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-calendar fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                Lista de hijos con esquema de vacunación
                <div class="col-lg-8">
                    <h3 class="mb-3">
                        <i class="fas fa-child me-2"></i>Mis Hijos - Esquema de Vacunación
                    </h3>

                    <%
                        List<Nino> ninos = (List<Nino>) request.getAttribute("ninos");
                        Map<Integer, Map<String, Object>> estadisticasNinos =
                                (Map<Integer, Map<String, Object>>) request.getAttribute("estadisticasNinos");

                        if (ninos != null && !ninos.isEmpty()) {
                            for (Nino nino : ninos) {
                                Map<String, Object> stats = estadisticasNinos.get(nino.getIdNino());
                                int porcentaje = (Integer) stats.get("porcentaje");
                                String progressClass = porcentaje >= 80 ? "progress-high" :
                                        porcentaje >= 50 ? "progress-medium" : "progress-low";
                    %>

                    <div class="card card-nino">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-8">
                                    <h5 class="card-title">
                                        <i class="fas fa-<%= "M".equals(nino.getGenero()) ? "mars" : "venus" %> me-2"></i>
                                        <%= nino.getNombre() %> <%= nino.getApellido() %>
                                    </h5>
                                    <p class="text-muted mb-1">
                                        <i class="fas fa-id-card me-2"></i>
                                        Cédula del niño o niña: <%= nino.getCedula() %>
                                    </p>
                                    <p class="text-muted mb-1">
                                        <i class="fas fa-birthday-cake me-2"></i>
                                        Edad: <%= nino.getEdadEnMeses() %> meses (<%= nino.getEdadEnAnios() %> años)
                                    </p>
                                    <p class="text-muted mb-3">
                                        <i class="fas fa-calendar me-2"></i>
                                        Fecha de nacimiento: <%= nino.getFechaNacimiento() %>
                                    </p>

                                    <div class="mb-3">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <small class="text-muted">SEGÚN ESQUEMA - INDICADOR DE PROGRESO</small>
                                            <small class="text-muted"><%= porcentaje %>%</small>
                                        </div>
                                        <div class="progress" style="height: 10px;">
                                            <div class="progress-bar <%= porcentaje >= 80 ? "bg-success" :
                                                                           porcentaje >= 50 ? "bg-warning" : "bg-danger" %>"
                                                 role="progressbar" style="width: <%= porcentaje %>%"
                                                 aria-valuenow="<%= porcentaje %>" aria-valuemin="0" aria-valuemax="100">
                                            </div>
                                        </div>
                                    </div>

                                    <div class="d-flex gap-2">
                                        <a href="historial-vacunacion?id=<%= nino.getIdNino() %>"
                                           class="btn btn-outline-primary btn-sm">
                                            <i class="fas fa-eye me-1"></i>Ver Esquema Completo
                                        </a>
                                        <a href="certificados?id=<%= nino.getIdNino() %>"
                                           class="btn btn-outline-success btn-sm">
                                            <i class="fas fa-download me-1"></i>Descargar Certificados
                                        </a>
                                    </div>
                                </div>
                                <div class="col-md-4 text-center">
                                    <div class="<%= progressClass %> progress-circle mx-auto mb-3">
                                        <%= porcentaje %>%
                                    </div>
                                    <% if (porcentaje >= 80) { %>
                                    <span class="badge bg-success">Captación temprana</span>
                                    <% } else if (porcentaje >= 50) { %>
                                    <span class="badge bg-warning">En progreso</span>
                                    <% } else { %>
                                    <span class="badge bg-danger">Captación tardía</span>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>

                    <%
                        }
                    } else {
                    %>

                    <div class="text-center py-5">
                        <i class="fas fa-child fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">No hay hijos registrados</h4>
                        <p class="text-muted">Registra a tu primer hijo para comenzar a llevar el control de sus vacunas.</p>
                        <a href="gestion-ninos" class="btn btn-primary">
                            <i class="fas fa-plus me-2"></i>Registrar Primer Hijo
                        </a>
                    </div>

                    <% } %>
                </div>

                Calendario y Alertas
                <div class="col-lg-4">
                    Calendario
                    <div class="calendario mb-4">
                        <h4 class="text-center mb-3">
                            <i class="fas fa-calendar me-2"></i>CALENDARIO
                        </h4>

                        <%
                            Map<String, Object> calendarioData = (Map<String, Object>) request.getAttribute("calendarioData");
                            if (calendarioData != null) {
                                String mes = (String) calendarioData.get("mes");
                                Integer anio = (Integer) calendarioData.get("anio");
                                Integer primerDiaSemana = (Integer) calendarioData.get("primerDiaSemana");
                                Integer diasEnMes = (Integer) calendarioData.get("diasEnMes");
                                Map<Integer, List<String>> eventos = (Map<Integer, List<String>>) calendarioData.get("eventos");
                        %>

                        <div class="text-center mb-3">
                            <h5><%= mes %> <%= anio %></h5>
                        </div>

                        <div class="row text-center mb-2">
                            <div class="col"><small><strong>L</strong></small></div>
                            <div class="col"><small><strong>M</strong></small></div>
                            <div class="col"><small><strong>M</strong></small></div>
                            <div class="col"><small><strong>J</strong></small></div>
                            <div class="col"><small><strong>V</strong></small></div>
                            <div class="col"><small><strong>S</strong></small></div>
                            <div class="col"><small><strong>D</strong></small></div>
                        </div>

                        <div class="calendario-grid">
                            <%
                                int dia = 1;
                                for (int semana = 0; semana < 6; semana++) {
                                    if (dia > diasEnMes) break;
                            %>
                            <div class="row">
                                <%
                                    for (int diaSemana = 0; diaSemana < 7; diaSemana++) {
                                        if (semana == 0 && diaSemana < primerDiaSemana) {
                                %>
                                <div class="col">
                                    <div class="dia-calendario"></div>
                                </div>
                                <%
                                } else if (dia <= diasEnMes) {
                                    boolean tieneEvento = eventos.containsKey(dia);
                                %>
                                <div class="col">
                                    <div class="dia-calendario <%= tieneEvento ? "dia-evento" : "" %>"
                                         title="<%= tieneEvento ? String.join(", ", eventos.get(dia)) : "" %>">
                                        <%= dia %>
                                    </div>
                                </div>
                                <%
                                    dia++;
                                } else {
                                %>
                                <div class="col">
                                    <div class="dia-calendario"></div>
                                </div>
                                <%
                                        }
                                    }
                                %>
                            </div>
                            <% } %>
                        </div>

                        <% } %>
                    </div>

                    Alertas y Recordatorios
                    <div class="card">
                        <div class="card-header">
                            <h5><i class="fas fa-bell me-2"></i>Alertas y recordatorios</h5>
                        </div>
                        <div class="card-body">
                            <%
                                List<Map<String, Object>> alertasRecientes =
                                        (List<Map<String, Object>>) request.getAttribute("alertasRecientes");

                                if (alertasRecientes != null && !alertasRecientes.isEmpty()) {
                                    for (Map<String, Object> alerta : alertasRecientes) {
                                        String prioridad = (String) alerta.get("prioridad");
                                        String alertaClass = "CRITICA".equals(prioridad) ? "alerta-critica" :
                                                "ALTA".equals(prioridad) ? "alerta-alta" : "alerta-media";
                            %>
                            <div class="alert alert-light <%= alertaClass %> mb-2">
                                <small class="text-muted d-block">
                                    <%= "VACUNA_PENDIENTE".equals(alerta.get("tipo")) ? "Vacuna Pendiente" :
                                            "PROXIMA_VACUNA".equals(alerta.get("tipo")) ? "Próxima Cita" : "Alerta" %>
                                </small>
                                <strong>2da Dosis: Vacuna <%= alerta.get("nombre_vacuna") %></strong><br>
                                <small>Aplicarla el 15/01/2025</small><br>
                                <small class="text-muted">Niño: <%= alerta.get("nombre_nino") %></small>
                            </div>
                            <%
                                }
                            } else {
                            %>
                            <div class="text-center text-muted">
                                <i class="fas fa-check-circle fa-2x mb-2"></i>
                                <p>No hay alertas pendientes</p>
                            </div>
                            <% } %>

                            <div class="text-center mt-3">
                                <a href="alertas" class="btn btn-outline-primary btn-sm">
                                    Ver todas las alertas
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            Sección de información educativa
            <div class="info-section mt-4">
                <div class="row">
                    <div class="col-md-6">
                        <h4><i class="fas fa-graduation-cap me-2"></i>¡Aprende más sobre las vacunas!</h4>
                        <div class="mt-3">
                            <a href="informacion-vacunas?seccion=importancia" class="btn btn-light me-2 mb-2">
                                <i class="fas fa-heart me-1"></i>¿POR QUÉ SON IMPORTANTES LAS VACUNAS?
                            </a>
                            <a href="informacion-vacunas?seccion=enfermedades" class="btn btn-light me-2 mb-2">
                                <i class="fas fa-shield-alt me-1"></i>ENFERMEDADES INMUNOPREVENIBLES
                            </a>
                            <a href="informacion-vacunas?seccion=guia" class="btn btn-light me-2 mb-2">
                                <i class="fas fa-book me-1"></i>GUÍA DE VACUNAS
                            </a>
                            <a href="centros-vacunacion" class="btn btn-light me-2 mb-2">
                                <i class="fas fa-map-marker-alt me-1"></i>¿DÓNDE PUEDO APLICAR LAS VACUNAS A MI HIJO?
                            </a>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <h4><i class="fas fa-gamepad me-2"></i>PON EN PRÁCTICA TUS CONOCIMIENTOS</h4>
                        <p>Evalúa tus conocimientos sobre vacunación con nuestros juegos educativos.</p>
                        <a href="juego-vacunas" class="btn btn-light">
                            <i class="fas fa-play me-2"></i>Comenzar Juego
                        </a>
                    </div>
                </div>
            </div>

            Centros de vacunación cercanos
            <div class="row mt-4">
                <div class="col-12">
                    <h3 class="mb-3">
                        <i class="fas fa-map-marker-alt me-2"></i>Centros de vacunación - Centro Histórico de Quito
                    </h3>

                    <div class="row">
                        <%
                            List<Map<String, String>> centrosSalud =
                                    (List<Map<String, String>>) request.getAttribute("centrosSalud");

                            if (centrosSalud != null) {
                                for (Map<String, String> centro : centrosSalud) {
                        %>
                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="centro-salud-card">
                                <h6><i class="fas fa-hospital me-2"></i><%= centro.get("nombre") %></h6>
                                <p class="mb-1">
                                    <i class="fas fa-map-marker-alt me-2"></i>
                                    <%= centro.get("direccion") %>
                                </p>
                                <p class="mb-0">
                                    <i class="fas fa-phone me-2"></i>
                                    <%= centro.get("telefono") %>
                                </p>
                            </div>
                        </div>
                        <%
                                }
                            }
                        %>
                    </div>

                    <div class="text-center mt-3">
                        <a href="centros-vacunacion" class="btn btn-primary">
                            <i class="fas fa-map me-2"></i>Ver Mapa Completo
                        </a>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Tooltip para días del calendario con eventos
    document.addEventListener('DOMContentLoaded', function() {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[title]'));
        var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });
</script>
</body>
</html>
