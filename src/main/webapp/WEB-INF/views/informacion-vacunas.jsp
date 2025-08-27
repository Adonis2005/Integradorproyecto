<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Información sobre Vacunas - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .info-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            margin-bottom: 20px;
            transition: transform 0.2s;
        }
        .info-card:hover {
            transform: translateY(-2px);
        }
        .nav-pills .nav-link {
            border-radius: 25px;
            margin: 5px;
        }
        .nav-pills .nav-link.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .enfermedad-card {
            border-left: 4px solid #007bff;
            padding: 15px;
            margin: 10px 0;
            background: #f8f9fa;
            border-radius: 0 10px 10px 0;
        }
        .esquema-timeline {
            position: relative;
            padding-left: 30px;
        }
        .esquema-timeline::before {
            content: '';
            position: absolute;
            left: 15px;
            top: 0;
            bottom: 0;
            width: 2px;
            background: #007bff;
        }
        .esquema-item {
            position: relative;
            margin-bottom: 30px;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .esquema-item::before {
            content: '';
            position: absolute;
            left: -37px;
            top: 20px;
            width: 12px;
            height: 12px;
            background: #007bff;
            border-radius: 50%;
            border: 3px solid white;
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
                    <small>
                        <% if (session.getAttribute("rol").equals(1)) { %>
                        Padre/Representante
                        <% } else if (session.getAttribute("rol").equals(2)) { %>
                        Personal de Salud
                        <% } else { %>
                        Administrador
                        <% } %>
                    </small>
                </div>

                <ul class="nav flex-column">
                    <% if (session.getAttribute("rol").equals(1)) { %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="dashboard-padre">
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
                            <i class="fas fa-bell me-2"></i>Alertas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="certificados">
                            <i class="fas fa-certificate me-2"></i>Certificados
                        </a>
                    </li>
                    <% } else if (session.getAttribute("rol").equals(2)) { %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="dashboard-medico">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <% } else { %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="dashboard-admin">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <% } %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="centros-vacunacion">
                            <i class="fas fa-map-marker-alt me-2"></i>Centros de Vacunación
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="informacion-vacunas">
                            <i class="fas fa-info-circle me-2"></i>Información sobre Vacunas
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
                    <i class="fas fa-graduation-cap me-2"></i>Información Educativa sobre Vacunas
                </h1>
            </div>

            Navegación por pestañas
            <ul class="nav nav-pills mb-4" id="pills-tab" role="tablist">
                <li class="nav-item" role="presentation">
                    <a class="nav-link <%= "importancia".equals(request.getAttribute("seccion")) ? "active" : "" %>"
                       href="informacion-vacunas?seccion=importancia">
                        <i class="fas fa-heart me-2"></i>¿Por qué son importantes?
                    </a>
                </li>
                <li class="nav-item" role="presentation">
                    <a class="nav-link <%= "enfermedades".equals(request.getAttribute("seccion")) ? "active" : "" %>"
                       href="informacion-vacunas?seccion=enfermedades">
                        <i class="fas fa-shield-alt me-2"></i>Enfermedades Prevenibles
                    </a>
                </li>
                <li class="nav-item" role="presentation">
                    <a class="nav-link <%= "guia".equals(request.getAttribute("seccion")) ? "active" : "" %>"
                       href="informacion-vacunas?seccion=guia">
                        <i class="fas fa-calendar-alt me-2"></i>Esquema Nacional
                    </a>
                </li>
            </ul>

            Contenido dinámico
            <%
                Map<String, Object> contenido = (Map<String, Object>) request.getAttribute("contenido");
                String seccion = (String) request.getAttribute("seccion");
            %>

            <div class="info-card card">
                <div class="card-header bg-primary text-white">
                    <h3><%= contenido.get("titulo") %></h3>
                </div>
                <div class="card-body">
                    <p class="lead"><%= contenido.get("descripcion") %></p>

                    <% if ("importancia".equals(seccion)) { %>
                    <div class="row">
                        <div class="col-md-8">
                            <h5><i class="fas fa-check-circle text-success me-2"></i>Beneficios de la Vacunación</h5>
                            <%
                                List<String> puntos = (List<String>) contenido.get("puntos");
                                for (String punto : puntos) {
                            %>
                            <div class="d-flex align-items-start mb-3">
                                <i class="fas fa-arrow-right text-primary me-3 mt-1"></i>
                                <p class="mb-0"><%= punto %></p>
                            </div>
                            <% } %>
                        </div>
                        <div class="col-md-4">
                            <div class="card bg-light">
                                <div class="card-body text-center">
                                    <i class="fas fa-chart-line fa-3x text-success mb-3"></i>
                                    <h5>Impacto Global</h5>
                                    <p>Las vacunas previenen entre <strong>2-3 millones</strong> de muertes cada año a nivel mundial.</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <% } else if ("enfermedades".equals(seccion)) { %>
                    <div class="row">
                        <%
                            List<Map<String, String>> enfermedades = (List<Map<String, String>>) contenido.get("enfermedades");
                            for (Map<String, String> enfermedad : enfermedades) {
                        %>
                        <div class="col-md-6 mb-3">
                            <div class="enfermedad-card">
                                <h6 class="text-primary">
                                    <i class="fas fa-virus me-2"></i><%= enfermedad.get("nombre") %>
                                </h6>
                                <p class="mb-1"><strong>Vacuna:</strong> <%= enfermedad.get("vacuna") %></p>
                                <p class="mb-0 text-muted"><%= enfermedad.get("descripcion") %></p>
                            </div>
                        </div>
                        <% } %>
                    </div>

                    <% } else if ("guia".equals(seccion)) { %>
                    <div class="esquema-timeline">
                        <%
                            List<Map<String, String>> esquema = (List<Map<String, String>>) contenido.get("esquema");
                            for (Map<String, String> item : esquema) {
                        %>
                        <div class="esquema-item">
                            <h5 class="text-primary">
                                <i class="fas fa-calendar me-2"></i><%= item.get("edad") %>
                            </h5>
                            <p class="mb-0">
                                <i class="fas fa-syringe me-2"></i>
                                <strong>Vacunas:</strong> <%= item.get("vacunas") %>
                            </p>
                        </div>
                        <% } %>
                    </div>
                    <% } %>
                </div>
            </div>

            Información adicional
            <div class="row mt-4">
                <div class="col-md-6">
                    <div class="card info-card">
                        <div class="card-header bg-success text-white">
                            <h5><i class="fas fa-question-circle me-2"></i>Preguntas Frecuentes</h5>
                        </div>
                        <div class="card-body">
                            <div class="accordion" id="faqAccordion">
                                <div class="accordion-item">
                                    <h2 class="accordion-header">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq1">
                                            ¿Las vacunas son seguras?
                                        </button>
                                    </h2>
                                    <div id="faq1" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                        <div class="accordion-body">
                                            Sí, las vacunas son muy seguras. Pasan por rigurosas pruebas antes de ser aprobadas y se monitorean continuamente.
                                        </div>
                                    </div>
                                </div>
                                <div class="accordion-item">
                                    <h2 class="accordion-header">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2">
                                            ¿Qué efectos secundarios pueden tener?
                                        </button>
                                    </h2>
                                    <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                        <div class="accordion-body">
                                            Los efectos secundarios más comunes son leves: dolor en el sitio de inyección, fiebre baja o irritabilidad temporal.
                                        </div>
                                    </div>
                                </div>
                                <div class="accordion-item">
                                    <h2 class="accordion-header">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3">
                                            ¿Qué pasa si mi hijo se atrasa en las vacunas?
                                        </button>
                                    </h2>
                                    <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                        <div class="accordion-body">
                                            No es necesario reiniciar el esquema. Consulta con el personal de salud para ponerse al día con las dosis faltantes.
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card info-card">
                        <div class="card-header bg-info text-white">
                            <h5><i class="fas fa-phone-alt me-2"></i>Contactos Útiles</h5>
                        </div>
                        <div class="card-body">
                            <div class="mb-3">
                                <h6><i class="fas fa-hospital me-2"></i>Ministerio de Salud Pública</h6>
                                <p class="mb-1">Línea gratuita: <strong>171</strong></p>
                                <p class="mb-1">Web: <a href="https://www.salud.gob.ec" target="_blank">www.salud.gob.ec</a></p>
                            </div>
                            <div class="mb-3">
                                <h6><i class="fas fa-shield-alt me-2"></i>Programa Ampliado de Inmunizaciones</h6>
                                <p class="mb-1">Teléfono: <strong>02-381-4400</strong></p>
                                <p class="mb-1">Email: pai@msp.gob.ec</p>
                            </div>
                            <div class="mb-3">
                                <h6><i class="fas fa-exclamation-triangle me-2"></i>Emergencias</h6>
                                <p class="mb-1">Emergencias médicas: <strong>911</strong></p>
                                <p class="mb-1">Cruz Roja: <strong>131</strong></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            Enlaces relacionados
            <div class="card info-card mt-4">
                <div class="card-header bg-warning text-dark">
                    <h5><i class="fas fa-link me-2"></i>Enlaces de Interés</h5>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-3">
                            <a href="centros-vacunacion" class="btn btn-outline-primary w-100 mb-2">
                                <i class="fas fa-map-marker-alt me-2"></i>Centros de Vacunación
                            </a>
                        </div>
                        <div class="col-md-3">
                            <a href="certificados" class="btn btn-outline-success w-100 mb-2">
                                <i class="fas fa-certificate me-2"></i>Descargar Certificados
                            </a>
                        </div>
                        <div class="col-md-3">
                            <a href="alertas" class="btn btn-outline-warning w-100 mb-2">
                                <i class="fas fa-bell me-2"></i>Ver Alertas
                            </a>
                        </div>
                        <div class="col-md-3">
                            <a href="historial-vacunacion" class="btn btn-outline-info w-100 mb-2">
                                <i class="fas fa-syringe me-2"></i>Esquema de Vacunación
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
