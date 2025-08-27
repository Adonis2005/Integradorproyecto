<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.Nino" %>
<%@ page import="model.Vacuna" %>
<%@ page import="model.Alerta" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Médico - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.8/index.global.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        }
        .stat-card {
            border-left: 4px solid #28a745;
            transition: transform 0.2s;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .stat-card:hover {
            transform: translateY(-2px);
        }
        .quick-action {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            border: none;
            color: white;
            padding: 15px;
            border-radius: 10px;
            transition: all 0.3s;
            text-decoration: none;
            display: block;
            text-align: center;
        }
        .quick-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,123,255,0.3);
            color: white;
        }
        .search-box {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .calendar-widget {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .inventory-alert {
            border-left: 4px solid #dc3545;
        }
        .priority-high { border-left-color: #dc3545; }
        .priority-medium { border-left-color: #ffc107; }
        .priority-low { border-left-color: #28a745; }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <i class="fas fa-user-md fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Médico/Enfermería</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="dashboard-medico">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="registro-vacunacion">
                            <i class="fas fa-syringe me-2"></i>Registrar Vacuna
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i>Gestión de Niños
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="historial-vacunacion">
                            <i class="fas fa-history me-2"></i>Historial Vacunas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="reportes">
                            <i class="fas fa-chart-bar me-2"></i>Reportes
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="alertas">
                            <i class="fas fa-bell me-2"></i>Alertas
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

        <!-- Main content -->
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">
                    <i class="fas fa-stethoscope me-2"></i>Dashboard Médico
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#modalRegistroVacuna">
                            <i class="fas fa-syringe me-2"></i>Registrar Vacuna
                        </button>
                        <button type="button" class="btn btn-outline-primary" data-bs-toggle="modal" data-bs-target="#modalBusquedaAvanzada">
                            <i class="fas fa-search me-2"></i>Búsqueda Avanzada
                        </button>
                    </div>
                </div>
            </div>

            <!--  Agregando búsqueda rápida -->
            <div class="search-box">
                <div class="row">
                    <div class="col-md-8">
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-search"></i></span>
                            <input type="text" class="form-control" id="busquedaRapida"
                                   placeholder="Buscar niño por nombre, apellido o cédula...">
                        </div>
                    </div>
                    <div class="col-md-4">
                        <select class="form-select" id="filtroEdad">
                            <option value="">Todas las edades</option>
                            <option value="0-6">0-6 meses</option>
                            <option value="6-12">6-12 meses</option>
                            <option value="12-24">1-2 años</option>
                            <option value="24+">Más de 2 años</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Estadísticas principales -->
            <div class="row mb-4">
                <% Map<String, Integer> estadisticas = (Map<String, Integer>) request.getAttribute("estadisticas"); %>
                <div class="col-md-3">
                    <div class="card stat-card text-white bg-primary">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4><%= estadisticas != null ? estadisticas.get("totalNinos") : 0 %></h4>
                                    <p class="card-text">Niños Registrados</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-child fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card stat-card text-white bg-success">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4><%= estadisticas != null ? estadisticas.get("vacunasHoy") : 0 %></h4>
                                    <p class="card-text">Vacunas Aplicadas Hoy</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-syringe fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card stat-card text-white bg-warning">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4><%= estadisticas != null ? estadisticas.get("vacunasPendientes") : 0 %></h4>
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
                    <div class="card stat-card text-white bg-info">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4><%= estadisticas != null ? estadisticas.get("coberturaPromedio") : 0 %>%</h4>
                                    <p class="card-text">Cobertura Promedio</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-chart-pie fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!--  Agregando sección de acciones rápidas mejorada -->
            <div class="row mb-4">
                <div class="col-12">
                    <h3 class="mb-3">
                        <i class="fas fa-bolt me-2"></i>Acciones Rápidas
                    </h3>
                    <div class="row">
                        <div class="col-md-2 mb-3">
                            <button class="btn quick-action w-100 h-100" data-bs-toggle="modal" data-bs-target="#modalRegistroVacuna">
                                <i class="fas fa-syringe fa-2x mb-2"></i>
                                <br>Registrar<br>Vacuna
                            </button>
                        </div>
                        <div class="col-md-2 mb-3">
                            <a href="gestion-ninos" class="btn quick-action w-100 h-100">
                                <i class="fas fa-child fa-2x mb-2"></i>
                                <br>Gestionar<br>Niños
                            </a>
                        </div>
                        <div class="col-md-2 mb-3">
                            <a href="reportes" class="btn quick-action w-100 h-100">
                                <i class="fas fa-chart-bar fa-2x mb-2"></i>
                                <br>Ver<br>Reportes
                            </a>
                        </div>
                        <div class="col-md-2 mb-3">
                            <a href="alertas" class="btn quick-action w-100 h-100">
                                <i class="fas fa-bell fa-2x mb-2"></i>
                                <br>Ver<br>Alertas
                            </a>
                        </div>
                        <div class="col-md-2 mb-3">
                            <button class="btn quick-action w-100 h-100" data-bs-toggle="modal" data-bs-target="#modalInventario">
                                <i class="fas fa-boxes fa-2x mb-2"></i>
                                <br>Inventario<br>Vacunas
                            </button>
                        </div>
                        <div class="col-md-2 mb-3">
                            <button class="btn quick-action w-100 h-100" data-bs-toggle="modal" data-bs-target="#modalCalendario">
                                <i class="fas fa-calendar fa-2x mb-2"></i>
                                <br>Programar<br>Cita
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!--  Agregando sección de calendario y tareas del día -->
            <div class="row mb-4">
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-calendar-check me-2"></i>Agenda del Día
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <h6 class="text-primary">
                                        <i class="fas fa-clock me-2"></i>Citas Programadas
                                    </h6>
                                    <div class="list-group list-group-flush">
                                        <div class="list-group-item d-flex justify-content-between align-items-center">
                                            <div>
                                                <strong>09:00</strong> - María González
                                                <br><small class="text-muted">Vacuna SRP</small>
                                            </div>
                                            <span class="badge bg-success rounded-pill">Confirmada</span>
                                        </div>
                                        <div class="list-group-item d-flex justify-content-between align-items-center">
                                            <div>
                                                <strong>10:30</strong> - Carlos Pérez
                                                <br><small class="text-muted">Control rutinario</small>
                                            </div>
                                            <span class="badge bg-warning rounded-pill">Pendiente</span>
                                        </div>
                                        <div class="list-group-item d-flex justify-content-between align-items-center">
                                            <div>
                                                <strong>14:00</strong> - Ana Rodríguez
                                                <br><small class="text-muted">Vacuna Hepatitis B</small>
                                            </div>
                                            <span class="badge bg-success rounded-pill">Confirmada</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <h6 class="text-danger">
                                        <i class="fas fa-exclamation-triangle me-2"></i>Tareas Urgentes
                                    </h6>
                                    <div class="list-group list-group-flush">
                                        <div class="list-group-item priority-high">
                                            <strong>Revisar inventario</strong>
                                            <br><small class="text-muted">Vacuna SRP - Stock bajo</small>
                                        </div>
                                        <div class="list-group-item priority-medium">
                                            <strong>Llamar a padres</strong>
                                            <br><small class="text-muted">5 niños con citas vencidas</small>
                                        </div>
                                        <div class="list-group-item priority-low">
                                            <strong>Actualizar registros</strong>
                                            <br><small class="text-muted">Completar historiales pendientes</small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!--  Agregando widget de inventario -->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-boxes me-2"></i>Estado del Inventario
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="mb-3">
                                <div class="d-flex justify-content-between">
                                    <span>BCG</span>
                                    <span class="text-success">85 dosis</span>
                                </div>
                                <div class="progress" style="height: 5px;">
                                    <div class="progress-bar bg-success" style="width: 85%"></div>
                                </div>
                            </div>

                            <div class="mb-3">
                                <div class="d-flex justify-content-between">
                                    <span>SRP</span>
                                    <span class="text-warning">12 dosis</span>
                                </div>
                                <div class="progress" style="height: 5px;">
                                    <div class="progress-bar bg-warning" style="width: 20%"></div>
                                </div>
                            </div>

                            <div class="mb-3">
                                <div class="d-flex justify-content-between">
                                    <span>Hepatitis B</span>
                                    <span class="text-danger">3 dosis</span>
                                </div>
                                <div class="progress" style="height: 5px;">
                                    <div class="progress-bar bg-danger" style="width: 5%"></div>
                                </div>
                            </div>

                            <div class="text-center mt-3">
                                <button class="btn btn-outline-primary btn-sm" data-bs-toggle="modal" data-bs-target="#modalInventario">
                                    <i class="fas fa-eye me-2"></i>Ver Inventario Completo
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Niños recientes -->
            <div class="row">
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">
                                <i class="fas fa-child me-2"></i>Niños Registrados Recientemente
                            </h5>
                            <div class="btn-group btn-group-sm">
                                <button class="btn btn-outline-secondary active" data-filter="todos">Todos</button>
                                <button class="btn btn-outline-secondary" data-filter="pendientes">Pendientes</button>
                                <button class="btn btn-outline-secondary" data-filter="completos">Completos</button>
                            </div>
                        </div>
                        <div class="card-body">
                            <%
                                List<Nino> ninos = (List<Nino>) request.getAttribute("ninos");
                                if (ninos != null && !ninos.isEmpty()) {
                                    int limite = Math.min(8, ninos.size());
                            %>
                            <div class="table-responsive">
                                <table class="table table-hover" id="tablaNinos">
                                    <thead>
                                    <tr>
                                        <th>Nombre</th>
                                        <th>Edad</th>
                                        <th>Género</th>
                                        <th>Estado</th>
                                        <th>Acciones</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <% for (int i = 0; i < limite; i++) {
                                        Nino nino = ninos.get(i);
                                    %>
                                    <tr>
                                        <td>
                                            <i class="fas fa-<%= "M".equals(nino.getGenero()) ? "mars text-primary" : "venus text-danger" %> me-2"></i>
                                            <%= nino.getNombre() %> <%= nino.getApellido() %>
                                            <br><small class="text-muted"><%= nino.getCedula() %></small>
                                        </td>
                                        <td>
                                            <%
                                                java.time.LocalDate nacimiento = nino.getFechaNacimiento().toLocalDate();
                                                java.time.LocalDate ahora = java.time.LocalDate.now();
                                                java.time.Period periodo = java.time.Period.between(nacimiento, ahora);
                                            %>
                                            <%= periodo.getYears() %> años<br>
                                            <small class="text-muted"><%= periodo.getMonths() %> meses</small>
                                        </td>
                                        <td>
                                                    <span class="badge bg-<%= "M".equals(nino.getGenero()) ? "primary" : "danger" %>">
                                                        <%= "M".equals(nino.getGenero()) ? "Masculino" : "Femenino" %>
                                                    </span>
                                        </td>
                                        <td>
                                            <%
                                                // Simular estado del esquema de vacunación
                                                int porcentaje = 65 + (i * 5);
                                                String estadoClass = porcentaje >= 80 ? "success" : porcentaje >= 50 ? "warning" : "danger";
                                                String estadoTexto = porcentaje >= 80 ? "Completo" : porcentaje >= 50 ? "En proceso" : "Atrasado";
                                            %>
                                            <span class="badge bg-<%= estadoClass %>"><%= estadoTexto %></span>
                                            <br><small class="text-muted"><%= porcentaje %>% completado</small>
                                        </td>
                                        <td>
                                            <div class="btn-group" role="group">
                                                <button class="btn btn-outline-success btn-sm"
                                                        onclick="registrarVacunaRapida(<%= nino.getIdNino() %>, '<%= nino.getNombre() %> <%= nino.getApellido() %>')"
                                                        title="Registrar vacuna">
                                                    <i class="fas fa-syringe"></i>
                                                </button>
                                                <a href="historial-vacunacion?id=<%= nino.getIdNino() %>"
                                                   class="btn btn-outline-info btn-sm" title="Ver historial">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <button class="btn btn-outline-warning btn-sm"
                                                        onclick="programarCita(<%= nino.getIdNino() %>)"
                                                        title="Programar cita">
                                                    <i class="fas fa-calendar-plus"></i>
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                    <% } %>
                                    </tbody>
                                </table>
                            </div>
                            <% } else { %>
                            <div class="text-center py-3">
                                <i class="fas fa-child fa-3x text-muted mb-3"></i>
                                <p class="text-muted">No hay niños registrados</p>
                            </div>
                            <% } %>
                        </div>
                    </div>
                </div>

                <!-- Alertas recientes -->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-bell me-2"></i>Alertas Recientes
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
                                List<Alerta> alertasRecientes = (List<Alerta>) request.getAttribute("alertasRecientes");
                                if (alertasRecientes != null && !alertasRecientes.isEmpty()) {
                                    for (Alerta alerta : alertasRecientes) {
                            %>
                            <div class="alert alert-<%= alerta.getPrioridad().toLowerCase() %> alert-sm" role="alert">
                                <i class="fas fa-<%= "alta".equals(alerta.getPrioridad().toLowerCase()) ? "exclamation-triangle" :
                                                        "media".equals(alerta.getPrioridad().toLowerCase()) ? "info-circle" : "check-circle" %> me-2"></i>
                                <strong><%= alerta.getTipo() %>:</strong> <%= alerta.getMensaje() %>
                                <br><small class="text-muted"><%= alerta.getFechaCreacion() %></small>
                            </div>
                            <% } } else { %>
                            <div class="alert alert-warning alert-sm" role="alert">
                                <i class="fas fa-exclamation-triangle me-2"></i>
                                <strong>Vacuna Vencida:</strong> 5 niños con SRP pendiente
                            </div>

                            <div class="alert alert-info alert-sm" role="alert">
                                <i class="fas fa-info-circle me-2"></i>
                                <strong>Recordatorio:</strong> Campaña de Influenza próxima
                            </div>

                            <div class="alert alert-danger alert-sm" role="alert">
                                <i class="fas fa-times-circle me-2"></i>
                                <strong>Crítico:</strong> 2 niños con esquema muy atrasado
                            </div>
                            <% } %>

                            <div class="text-center mt-3">
                                <a href="alertas" class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-eye me-2"></i>Ver Todas las Alertas
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<!-- Modal Registro Rápido de Vacuna -->
<div class="modal fade" id="modalRegistroVacuna" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title">
                    <i class="fas fa-syringe me-2"></i>Registro Rápido de Vacuna
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="registro-vacunacion" id="formVacuna">
                <div class="modal-body">
                    <input type="hidden" name="accion" value="registrar">

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="idNino" class="form-label">
                                <i class="fas fa-child me-2"></i>Niño
                            </label>
                            <select class="form-select" id="idNino" name="idNino" required>
                                <option value="">Seleccione un niño</option>
                                <% if (ninos != null) {
                                    for (Nino nino : ninos) { %>
                                <option value="<%= nino.getIdNino() %>">
                                    <%= nino.getNombre() %> <%= nino.getApellido() %> - <%= nino.getCedula() %>
                                </option>
                                <% } } %>
                            </select>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="idVacuna" class="form-label">
                                <i class="fas fa-syringe me-2"></i>Vacuna
                            </label>
                            <select class="form-select" id="idVacuna" name="idVacuna" required>
                                <option value="">Seleccione una vacuna</option>
                                <%
                                    List<Vacuna> vacunas = (List<Vacuna>) request.getAttribute("vacunas");
                                    if (vacunas != null) {
                                        for (Vacuna vacuna : vacunas) { %>
                                <option value="<%= vacuna.getIdVacuna() %>">
                                    <%= vacuna.getNombre() %> - <%= vacuna.getEdadRecomendada() %> meses
                                </option>
                                <% } } %>
                            </select>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label for="fechaAplicacion" class="form-label">
                                <i class="fas fa-calendar me-2"></i>Fecha Aplicación
                            </label>
                            <input type="date" class="form-control" id="fechaAplicacion" name="fechaAplicacion"
                                   value="<%= new java.sql.Date(System.currentTimeMillis()) %>" required>
                        </div>

                        <div class="col-md-4 mb-3">
                            <label for="lote" class="form-label">
                                <i class="fas fa-barcode me-2"></i>Lote
                            </label>
                            <input type="text" class="form-control" id="lote" name="lote"
                                   placeholder="Ej: LOT2024001" required>
                        </div>

                        <div class="col-md-4 mb-3">
                            <label for="dosis" class="form-label">
                                <i class="fas fa-hashtag me-2"></i>Dosis
                            </label>
                            <select class="form-select" id="dosis" name="dosis" required>
                                <option value="">Seleccione</option>
                                <option value="1">Primera dosis</option>
                                <option value="2">Segunda dosis</option>
                                <option value="3">Tercera dosis</option>
                                <option value="4">Cuarta dosis</option>
                                <option value="5">Quinta dosis</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="observaciones" class="form-label">
                            <i class="fas fa-notes-medical me-2"></i>Observaciones
                        </label>
                        <textarea class="form-control" id="observaciones" name="observaciones"
                                  rows="3" placeholder="Observaciones médicas (opcional)"></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="fas fa-times me-2"></i>Cancelar
                    </button>
                    <button type="submit" class="btn btn-success">
                        <i class="fas fa-save me-2"></i>Registrar Vacuna
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!--  Agregando modales adicionales para funcionalidades avanzadas -->

<!-- Modal Búsqueda Avanzada -->
<div class="modal fade" id="modalBusquedaAvanzada" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">
                    <i class="fas fa-search me-2"></i>Búsqueda Avanzada
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="formBusquedaAvanzada">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Nombre del niño</label>
                            <input type="text" class="form-control" name="nombre">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Cédula</label>
                            <input type="text" class="form-control" name="cedula">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Edad mínima (meses)</label>
                            <input type="number" class="form-control" name="edadMin">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Edad máxima (meses)</label>
                            <input type="number" class="form-control" name="edadMax">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Género</label>
                            <select class="form-select" name="genero">
                                <option value="">Todos</option>
                                <option value="M">Masculino</option>
                                <option value="F">Femenino</option>
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Estado del esquema</label>
                            <select class="form-select" name="estadoEsquema">
                                <option value="">Todos</option>
                                <option value="completo">Completo</option>
                                <option value="proceso">En proceso</option>
                                <option value="atrasado">Atrasado</option>
                            </select>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Vacuna específica</label>
                            <select class="form-select" name="vacuna">
                                <option value="">Todas</option>
                                <%
                                    List<Vacuna> vacunas = (List<Vacuna>) request.getAttribute("vacunas");
                                    if (vacunas != null) {
                                        for (Vacuna vacuna : vacunas) { %>
                                <option value="<%= vacuna.getIdVacuna() %>"><%= vacuna.getNombre() %></option>
                                <% } } %>
                            </select>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-primary" onclick="ejecutarBusquedaAvanzada()">
                    <i class="fas fa-search me-2"></i>Buscar
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Modal Inventario -->
<div class="modal fade" id="modalInventario" tabindex="-1">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header bg-info text-white">
                <h5 class="modal-title">
                    <i class="fas fa-boxes me-2"></i>Inventario de Vacunas
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="table-responsive">
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Vacuna</th>
                            <th>Stock Actual</th>
                            <th>Stock Mínimo</th>
                            <th>Lote</th>
                            <th>Vencimiento</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td>BCG</td>
                            <td><span class="badge bg-success">85</span></td>
                            <td>20</td>
                            <td>LOT2024001</td>
                            <td>2024-12-31</td>
                            <td><span class="badge bg-success">Óptimo</span></td>
                            <td>
                                <button class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-edit"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <td>SRP</td>
                            <td><span class="badge bg-warning">12</span></td>
                            <td>15</td>
                            <td>LOT2024002</td>
                            <td>2024-11-15</td>
                            <td><span class="badge bg-warning">Bajo</span></td>
                            <td>
                                <button class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-edit"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <td>Hepatitis B</td>
                            <td><span class="badge bg-danger">3</span></td>
                            <td>10</td>
                            <td>LOT2024003</td>
                            <td>2024-10-30</td>
                            <td><span class="badge bg-danger">Crítico</span></td>
                            <td>
                                <button class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-edit"></i>
                                </button>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
                <button type="button" class="btn btn-success">
                    <i class="fas fa-plus me-2"></i>Agregar Stock
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Modal Calendario -->
<div class="modal fade" id="modalCalendario" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-warning text-dark">
                <h5 class="modal-title">
                    <i class="fas fa-calendar me-2"></i>Programar Cita
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="formProgramarCita">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Niño</label>
                            <select class="form-select" name="idNino" required>
                                <option value="">Seleccione un niño</option>
                                <% if (ninos != null) {
                                    for (Nino nino : ninos) { %>
                                <option value="<%= nino.getIdNino() %>">
                                    <%= nino.getNombre() %> <%= nino.getApellido() %>
                                </option>
                                <% } } %>
                            </select>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Tipo de cita</label>
                            <select class="form-select" name="tipoCita" required>
                                <option value="">Seleccione</option>
                                <option value="vacunacion">Vacunación</option>
                                <option value="control">Control rutinario</option>
                                <option value="seguimiento">Seguimiento</option>
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Fecha</label>
                            <input type="date" class="form-control" name="fecha" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Hora</label>
                            <input type="time" class="form-control" name="hora" required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Observaciones</label>
                        <textarea class="form-control" name="observaciones" rows="3"></textarea>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-warning" onclick="guardarCita()">
                    <i class="fas fa-save me-2"></i>Programar Cita
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Función para registro rápido de vacuna
    function registrarVacunaRapida(idNino, nombreNino) {
        document.getElementById('idNino').value = idNino;
        new bootstrap.Modal(document.getElementById('modalRegistroVacuna')).show();
    }

    // Validar fecha no futura
    document.getElementById('fechaAplicacion').addEventListener('change', function() {
        const fechaSeleccionada = new Date(this.value);
        const hoy = new Date();
        hoy.setHours(0, 0, 0, 0);

        if (fechaSeleccionada > hoy) {
            alert('La fecha de aplicación no puede ser futura');
            this.value = new Date().toISOString().split('T')[0];
        }
    });

    //  Agregando funcionalidades JavaScript avanzadas

    // Búsqueda en tiempo real
    document.getElementById('busquedaRapida').addEventListener('input', function() {
        const termino = this.value.toLowerCase();
        const filas = document.querySelectorAll('#tablaNinos tbody tr');

        filas.forEach(fila => {
            const texto = fila.textContent.toLowerCase();
            fila.style.display = texto.includes(termino) ? '' : 'none';
        });
    });

    // Filtros de edad
    document.getElementById('filtroEdad').addEventListener('change', function() {
        const filtro = this.value;
        const filas = document.querySelectorAll('#tablaNinos tbody tr');

        filas.forEach(fila => {
            if (!filtro) {
                fila.style.display = '';
                return;
            }

            const edadTexto = fila.cells[1].textContent;
            const años = parseInt(edadTexto.match(/(\d+) años/)?.[1] || 0);
            const meses = parseInt(edadTexto.match(/(\d+) meses/)?.[1] || 0);
            const edadEnMeses = años * 12 + meses;

            let mostrar = false;
            switch(filtro) {
                case '0-6': mostrar = edadEnMeses <= 6; break;
                case '6-12': mostrar = edadEnMeses > 6 && edadEnMeses <= 12; break;
                case '12-24': mostrar = edadEnMeses > 12 && edadEnMeses <= 24; break;
                case '24+': mostrar = edadEnMeses > 24; break;
            }

            fila.style.display = mostrar ? '' : 'none';
        });
    });

    // Filtros de estado
    document.querySelectorAll('[data-filter]').forEach(btn => {
        btn.addEventListener('click', function() {
            document.querySelectorAll('[data-filter]').forEach(b => b.classList.remove('active'));
            this.classList.add('active');

            const filtro = this.dataset.filter;
            const filas = document.querySelectorAll('#tablaNinos tbody tr');

            filas.forEach(fila => {
                if (filtro === 'todos') {
                    fila.style.display = '';
                    return;
                }

                const estadoBadge = fila.querySelector('.badge');
                const estado = estadoBadge.textContent.toLowerCase();

                let mostrar = false;
                switch(filtro) {
                    case 'pendientes': mostrar = estado.includes('atrasado') || estado.includes('proceso'); break;
                    case 'completos': mostrar = estado.includes('completo'); break;
                }

                fila.style.display = mostrar ? '' : 'none';
            });
        });
    });

    // Función para programar cita
    function programarCita(idNino) {
        document.querySelector('[name="idNino"]').value = idNino;
        new bootstrap.Modal(document.getElementById('modalCalendario')).show();
    }

    // Función para ejecutar búsqueda avanzada
    function ejecutarBusquedaAvanzada() {
        const formData = new FormData(document.getElementById('formBusquedaAvanzada'));
        // Implementar lógica de búsqueda avanzada
        console.log('Ejecutando búsqueda avanzada:', Object.fromEntries(formData));
        bootstrap.Modal.getInstance(document.getElementById('modalBusquedaAvanzada')).hide();
    }

    // Función para guardar cita
    function guardarCita() {
        const formData = new FormData(document.getElementById('formProgramarCita'));
        // Implementar lógica para guardar cita
        console.log('Guardando cita:', Object.fromEntries(formData));
        bootstrap.Modal.getInstance(document.getElementById('modalCalendario')).hide();
    }

    // Actualizar estadísticas cada 30 segundos
    setInterval(function() {
        // Implementar actualización automática de estadísticas
        console.log('Actualizando estadísticas...');
    }, 30000);
</script>
</body>
</html>
