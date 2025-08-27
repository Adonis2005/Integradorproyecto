<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.Nino" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Historial de Vacunación - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
        }
        .vaccine-card {
            border-left: 4px solid;
            transition: transform 0.2s;
            margin-bottom: 1rem;
        }
        .vaccine-card:hover {
            transform: translateY(-2px);
        }
        .vaccine-completa { border-left-color: #28a745; }
        .vaccine-parcial { border-left-color: #ffc107; }
        .vaccine-pendiente { border-left-color: #dc3545; }

        .timeline {
            position: relative;
            padding-left: 2rem;
        }
        .timeline::before {
            content: '';
            position: absolute;
            left: 1rem;
            top: 0;
            bottom: 0;
            width: 2px;
            background: #dee2e6;
        }
        .timeline-item {
            position: relative;
            margin-bottom: 2rem;
        }
        .timeline-marker {
            position: absolute;
            left: -1.5rem;
            width: 1rem;
            height: 1rem;
            border-radius: 50%;
            border: 2px solid #fff;
        }
        .timeline-marker.completa { background-color: #28a745; }
        .timeline-marker.parcial { background-color: #ffc107; }
        .timeline-marker.pendiente { background-color: #dc3545; }

        .progress-circle {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            font-weight: bold;
            color: white;
            margin: 0 auto;
        }
        .progress-high { background: linear-gradient(135deg, #28a745 0%, #20c997 100%); }
        .progress-medium { background: linear-gradient(135deg, #ffc107 0%, #fd7e14 100%); }
        .progress-low { background: linear-gradient(135deg, #dc3545 0%, #e83e8c 100%); }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <i class="fas fa-history fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Historial de Vacunación</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="<%= (Integer) session.getAttribute("rol") == 1 ? "dashboard-padre" : (Integer) session.getAttribute("rol") == 2 ? "dashboard-medico" : "dashboard-admin" %>">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="historial-vacunacion">
                            <i class="fas fa-history me-2"></i>Historial Vacunas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i>Gestión de Niños
                        </a>
                    </li>
                    <% if ((Integer) session.getAttribute("rol") == 2) { %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="registro-vacunacion">
                            <i class="fas fa-syringe me-2"></i>Registrar Vacuna
                        </a>
                    </li>
                    <% } %>
                    <li class="nav-item mt-3">
                        <a class="nav-link text-white" href="logout">
                            <i class="fas fa-sign-out-alt me-2"></i>Cerrar Sesión
                        </a>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Main content -->
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
            <%
                Nino nino = (Nino) request.getAttribute("nino");
                Integer porcentajeVacunacion = (Integer) request.getAttribute("porcentajeVacunacion");
                Integer edadMeses = (Integer) request.getAttribute("edadMeses");
            %>

            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">
                    <i class="fas fa-history me-2"></i>Historial de Vacunación
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <a href="historial-vacunacion" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Volver
                        </a>
                        <button type="button" class="btn btn-outline-primary" onclick="imprimirHistorial()">
                            <i class="fas fa-print me-2"></i>Imprimir
                        </button>
                    </div>
                </div>
            </div>

            <!-- Información del niño -->
            <div class="row mb-4">
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-8">
                                    <h3 class="card-title">
                                        <i class="fas fa-<%= "M".equals(nino.getGenero()) ? "mars text-primary" : "venus text-danger" %> me-2"></i>
                                        <%= nino.getNombre() %> <%= nino.getApellido() %>
                                    </h3>
                                    <div class="row">
                                        <div class="col-md-6">
                                            <p class="mb-1">
                                                <i class="fas fa-id-card me-2 text-muted"></i>
                                                <strong>Cédula:</strong> <%= nino.getCedula() %>
                                            </p>
                                            <p class="mb-1">
                                                <i class="fas fa-birthday-cake me-2 text-muted"></i>
                                                <strong>Fecha Nacimiento:</strong> <%= nino.getFechaNacimiento() %>
                                            </p>
                                        </div>
                                        <div class="col-md-6">
                                            <p class="mb-1">
                                                <i class="fas fa-venus-mars me-2 text-muted"></i>
                                                <strong>Género:</strong>
                                                <span class="badge bg-<%= "M".equals(nino.getGenero()) ? "primary" : "danger" %>">
                                                        <%= "M".equals(nino.getGenero()) ? "Masculino" : "Femenino" %>
                                                    </span>
                                            </p>
                                            <p class="mb-1">
                                                <i class="fas fa-clock me-2 text-muted"></i>
                                                <strong>Edad:</strong>
                                                <%= edadMeses / 12 %> años, <%= edadMeses % 12 %> meses
                                            </p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4 text-center">
                                    <div class="progress-circle progress-<%= porcentajeVacunacion >= 80 ? "high" : porcentajeVacunacion >= 50 ? "medium" : "low" %>">
                                        <%= porcentajeVacunacion %>%
                                    </div>
                                    <p class="mt-2 mb-0">
                                        <strong>Esquema Completado</strong>
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Resumen rápido -->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">
                                <i class="fas fa-chart-pie me-2"></i>Resumen
                            </h5>
                            <%
                                List<Map<String, Object>> esquemaCompleto = (List<Map<String, Object>>) request.getAttribute("esquemaCompleto");
                                int completas = 0, parciales = 0, pendientes = 0;
                                for (Map<String, Object> vacuna : esquemaCompleto) {
                                    String estado = (String) vacuna.get("estado");
                                    if ("COMPLETA".equals(estado)) completas++;
                                    else if ("PARCIAL".equals(estado)) parciales++;
                                    else pendientes++;
                                }
                            %>
                            <div class="mb-2">
                                <span class="badge bg-success me-2"><%= completas %></span>
                                Vacunas Completas
                            </div>
                            <div class="mb-2">
                                <span class="badge bg-warning me-2"><%= parciales %></span>
                                Vacunas Parciales
                            </div>
                            <div class="mb-2">
                                <span class="badge bg-danger me-2"><%= pendientes %></span>
                                Vacunas Pendientes
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Esquema de vacunación -->
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-syringe me-2"></i>Esquema de Vacunación Completo
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="timeline">
                                <% for (Map<String, Object> vacuna : esquemaCompleto) {
                                    String estado = (String) vacuna.get("estado");
                                    String claseEstado = estado.toLowerCase();
                                %>
                                <div class="timeline-item">
                                    <div class="timeline-marker <%= claseEstado %>"></div>
                                    <div class="card vaccine-card vaccine-<%= claseEstado %>">
                                        <div class="card-body">
                                            <div class="row align-items-center">
                                                <div class="col-md-6">
                                                    <h6 class="card-title mb-1">
                                                        <i class="fas fa-syringe me-2"></i>
                                                        <%= vacuna.get("nombre") %>
                                                    </h6>
                                                    <p class="card-text text-muted mb-2">
                                                        <%= vacuna.get("descripcion") %>
                                                    </p>
                                                    <small class="text-muted">
                                                        <i class="fas fa-clock me-1"></i>
                                                        Edad recomendada: <%= vacuna.get("edad_recomendada") %> meses
                                                    </small>
                                                </div>
                                                <div class="col-md-3 text-center">
                                                    <div class="mb-2">
                                                            <span class="badge bg-<%= "COMPLETA".equals(estado) ? "success" : "PARCIAL".equals(estado) ? "warning" : "danger" %> fs-6">
                                                                <%= estado %>
                                                            </span>
                                                    </div>
                                                    <div class="progress" style="height: 8px;">
                                                        <%
                                                            int dosisAplicadas = (Integer) vacuna.get("dosis_aplicadas");
                                                            int dosisTotales = (Integer) vacuna.get("dosis_totales");
                                                            double porcentajeDosis = dosisTotales > 0 ? (dosisAplicadas * 100.0 / dosisTotales) : 0;
                                                        %>
                                                        <div class="progress-bar bg-<%= "COMPLETA".equals(estado) ? "success" : "PARCIAL".equals(estado) ? "warning" : "danger" %>"
                                                             role="progressbar"
                                                             style="width: <%= porcentajeDosis %>%">
                                                        </div>
                                                    </div>
                                                    <small class="text-muted">
                                                        <%= dosisAplicadas %>/<%= dosisTotales %> dosis
                                                    </small>
                                                </div>
                                                <div class="col-md-3 text-end">
                                                    <% if (vacuna.get("ultima_aplicacion") != null) { %>
                                                    <p class="mb-1">
                                                        <small class="text-muted">
                                                            <i class="fas fa-calendar me-1"></i>
                                                            Última: <%= vacuna.get("ultima_aplicacion") %>
                                                        </small>
                                                    </p>
                                                    <% } %>

                                                    <% if ((Integer) session.getAttribute("rol") == 2 && !"COMPLETA".equals(estado)) { %>
                                                    <button class="btn btn-outline-success btn-sm"
                                                            onclick="registrarDosis(<%= nino.getIdNino() %>, <%= vacuna.get("id_vacuna") %>, <%= dosisAplicadas + 1 %>)">
                                                        <i class="fas fa-syringe me-1"></i>
                                                        Aplicar Dosis <%= dosisAplicadas + 1 %>
                                                    </button>
                                                    <% } %>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <% } %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Vacunas pendientes destacadas -->
            <%
                List<Map<String, Object>> vacunasPendientes = (List<Map<String, Object>>) request.getAttribute("vacunasPendientes");
                if (vacunasPendientes != null && !vacunasPendientes.isEmpty()) {
            %>
            <div class="row mt-4">
                <div class="col-12">
                    <div class="card border-warning">
                        <div class="card-header bg-warning text-dark">
                            <h5 class="mb-0">
                                <i class="fas fa-exclamation-triangle me-2"></i>Vacunas Pendientes Prioritarias
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <% for (Map<String, Object> pendiente : vacunasPendientes) { %>
                                <div class="col-md-6 mb-3">
                                    <div class="alert alert-warning" role="alert">
                                        <h6 class="alert-heading">
                                            <i class="fas fa-syringe me-2"></i>
                                            <%= pendiente.get("nombre") %>
                                        </h6>
                                        <p class="mb-2"><%= pendiente.get("descripcion") %></p>
                                        <hr>
                                        <p class="mb-0">
                                            <small>
                                                <i class="fas fa-clock me-1"></i>
                                                Edad recomendada: <%= pendiente.get("edad_recomendada") %> meses |
                                                <i class="fas fa-hashtag me-1"></i>
                                                Dosis pendientes: <%= pendiente.get("dosis_pendientes") %>
                                            </small>
                                        </p>
                                    </div>
                                </div>
                                <% } %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <% } %>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function registrarDosis(idNino, idVacuna, numeroDosis) {
        if (confirm(`¿Confirma que desea registrar la dosis ${numeroDosis} de esta vacuna?`)) {
            window.location.href = `registro-vacunacion?idNino=${idNino}&idVacuna=${idVacuna}&dosis=${numeroDosis}`;
        }
    }

    function imprimirHistorial() {
        window.print();
    }
</script>
</body>
</html>
