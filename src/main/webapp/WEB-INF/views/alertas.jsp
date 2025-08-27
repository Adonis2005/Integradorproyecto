<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Alertas - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #dc3545 0%, #fd7e14 100%);
        }
        .alert-card {
            border-left: 4px solid;
            transition: transform 0.2s;
        }
        .alert-card:hover {
            transform: translateY(-2px);
        }
        .alert-critica { border-left-color: #dc3545; }
        .alert-alta { border-left-color: #fd7e14; }
        .alert-media { border-left-color: #ffc107; }
        .alert-baja { border-left-color: #28a745; }

        .priority-badge {
            font-size: 0.75rem;
            padding: 0.25rem 0.5rem;
        }

        .stats-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <i class="fas fa-bell fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Sistema de Alertas</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="<%= (Integer) session.getAttribute("rol") == 1 ? "dashboard-padre" : "dashboard-medico" %>">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="alertas">
                            <i class="fas fa-bell me-2"></i>Alertas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i>Gestión de Niños
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="historial-vacunacion">
                            <i class="fas fa-syringe me-2"></i>Historial Vacunas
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
                    <i class="fas fa-bell me-2"></i>Sistema de Alertas
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <button type="button" class="btn btn-outline-primary" onclick="actualizarAlertas()">
                            <i class="fas fa-sync-alt me-2"></i>Actualizar
                        </button>
                    </div>
                </div>
            </div>

            <!-- Estadísticas de alertas -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card stats-card">
                        <div class="card-body text-center">
                            <i class="fas fa-exclamation-triangle fa-2x mb-2"></i>
                            <h3><%= request.getAttribute("totalAlertas") %></h3>
                            <p class="mb-0">Total Alertas</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-danger">
                        <div class="card-body text-center">
                            <i class="fas fa-times-circle fa-2x mb-2"></i>
                            <h3><%= request.getAttribute("alertasCriticas") %></h3>
                            <p class="mb-0">Críticas</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-warning">
                        <div class="card-body text-center">
                            <i class="fas fa-clock fa-2x mb-2"></i>
                            <h3><%= ((List<Map<String, Object>>) request.getAttribute("vacunasPendientes")).size() %></h3>
                            <p class="mb-0">Pendientes</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-info">
                        <div class="card-body text-center">
                            <i class="fas fa-calendar fa-2x mb-2"></i>
                            <h3><%= ((List<Map<String, Object>>) request.getAttribute("proximasVacunas")).size() %></h3>
                            <p class="mb-0">Próximas</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Alertas Críticas -->
            <%
                List<Map<String, Object>> vacunasVencidas = (List<Map<String, Object>>) request.getAttribute("vacunasVencidas");
                if (vacunasVencidas != null && !vacunasVencidas.isEmpty()) {
            %>
            <div class="row mb-4">
                <div class="col-12">
                    <h3 class="text-danger">
                        <i class="fas fa-times-circle me-2"></i>Alertas Críticas - Vacunas Vencidas
                    </h3>
                    <div class="row">
                        <% for (Map<String, Object> alerta : vacunasVencidas) { %>
                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card alert-card alert-critica">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                        <h6 class="card-title mb-0">
                                            <i class="fas fa-child me-2"></i>
                                            <%= alerta.get("nombre_nino") %>
                                        </h6>
                                        <span class="badge bg-danger priority-badge">CRÍTICA</span>
                                    </div>
                                    <p class="card-text">
                                        <small class="text-muted">
                                            <i class="fas fa-id-card me-1"></i>
                                            <%= alerta.get("cedula") %>
                                        </small>
                                    </p>
                                    <div class="alert alert-danger alert-sm mb-2">
                                        <i class="fas fa-syringe me-2"></i>
                                        <strong><%= alerta.get("nombre_vacuna") %></strong>
                                        <br>
                                        <small>
                                            Vencida por <%= alerta.get("meses_vencida") %> meses
                                            <br>
                                            Edad recomendada: <%= alerta.get("edad_recomendada") %> meses
                                        </small>
                                    </div>
                                    <div class="d-flex justify-content-between">
                                        <button class="btn btn-outline-success btn-sm"
                                                onclick="registrarVacuna(<%= alerta.get("id_nino") %>, <%= alerta.get("id_vacuna") %>)">
                                            <i class="fas fa-syringe me-1"></i>Vacunar
                                        </button>
                                        <a href="historial-vacunacion?id=<%= alerta.get("id_nino") %>"
                                           class="btn btn-outline-info btn-sm">
                                            <i class="fas fa-eye me-1"></i>Ver Historial
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>
            <% } %>

            <!-- Esquemas Atrasados -->
            <%
                List<Map<String, Object>> esquemasAtrasados = (List<Map<String, Object>>) request.getAttribute("esquemasAtrasados");
                if (esquemasAtrasados != null && !esquemasAtrasados.isEmpty()) {
            %>
            <div class="row mb-4">
                <div class="col-12">
                    <h3 class="text-warning">
                        <i class="fas fa-exclamation-triangle me-2"></i>Esquemas de Vacunación Atrasados
                    </h3>
                    <div class="row">
                        <% for (Map<String, Object> alerta : esquemasAtrasados) { %>
                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card alert-card alert-<%= ((String) alerta.get("prioridad")).toLowerCase() %>">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                        <h6 class="card-title mb-0">
                                            <i class="fas fa-child me-2"></i>
                                            <%= alerta.get("nombre_nino") %>
                                        </h6>
                                        <span class="badge bg-<%= "CRITICA".equals(alerta.get("prioridad")) ? "danger" : "ALTA".equals(alerta.get("prioridad")) ? "warning" : "secondary" %> priority-badge">
                                                <%= alerta.get("prioridad") %>
                                            </span>
                                    </div>
                                    <p class="card-text">
                                        <small class="text-muted">
                                            <i class="fas fa-id-card me-1"></i>
                                            <%= alerta.get("cedula") %> - <%= alerta.get("edad_actual") %> meses
                                        </small>
                                    </p>
                                    <div class="mb-2">
                                        <div class="progress" style="height: 8px;">
                                            <div class="progress-bar bg-<%= Double.parseDouble(alerta.get("porcentaje_completado").toString()) < 30 ? "danger" : Double.parseDouble(alerta.get("porcentaje_completado").toString()) < 70 ? "warning" : "success" %>"
                                                 role="progressbar"
                                                 style="width: <%= alerta.get("porcentaje_completado") %>%">
                                            </div>
                                        </div>
                                        <small class="text-muted">
                                            <%= String.format("%.1f", alerta.get("porcentaje_completado")) %>% completado
                                            (<%= alerta.get("vacunas_completas") %>/<%= alerta.get("vacunas_esperadas") %>)
                                        </small>
                                    </div>
                                    <div class="d-flex justify-content-between">
                                        <a href="historial-vacunacion?id=<%= alerta.get("id_nino") %>"
                                           class="btn btn-outline-info btn-sm">
                                            <i class="fas fa-eye me-1"></i>Ver Esquema
                                        </a>
                                        <button class="btn btn-outline-success btn-sm"
                                                onclick="planificarVacunas(<%= alerta.get("id_nino") %>)">
                                            <i class="fas fa-calendar me-1"></i>Planificar
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>
            <% } %>

            <!-- Vacunas Pendientes -->
            <%
                List<Map<String, Object>> vacunasPendientes = (List<Map<String, Object>>) request.getAttribute("vacunasPendientes");
                if (vacunasPendientes != null && !vacunasPendientes.isEmpty()) {
            %>
            <div class="row mb-4">
                <div class="col-12">
                    <h3 class="text-primary">
                        <i class="fas fa-clock me-2"></i>Vacunas Pendientes
                    </h3>
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead class="table-dark">
                            <tr>
                                <th>Niño</th>
                                <th>Vacuna</th>
                                <th>Edad Actual</th>
                                <th>Edad Recomendada</th>
                                <th>Dosis Pendientes</th>
                                <th>Prioridad</th>
                                <th>Acciones</th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (Map<String, Object> alerta : vacunasPendientes.subList(0, Math.min(10, vacunasPendientes.size()))) { %>
                            <tr>
                                <td>
                                    <strong><%= alerta.get("nombre_nino") %></strong>
                                    <br>
                                    <small class="text-muted"><%= alerta.get("cedula") %></small>
                                </td>
                                <td><%= alerta.get("nombre_vacuna") %></td>
                                <td><%= alerta.get("edad_actual") %> meses</td>
                                <td><%= alerta.get("edad_recomendada") %> meses</td>
                                <td>
                                            <span class="badge bg-warning">
                                                <%= alerta.get("dosis_pendientes") %> dosis
                                            </span>
                                </td>
                                <td>
                                            <span class="badge bg-<%= "CRITICA".equals(alerta.get("prioridad")) ? "danger" : "ALTA".equals(alerta.get("prioridad")) ? "warning" : "secondary" %>">
                                                <%= alerta.get("prioridad") %>
                                            </span>
                                </td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <button class="btn btn-outline-success btn-sm"
                                                onclick="registrarVacuna(<%= alerta.get("id_nino") %>, <%= alerta.get("id_vacuna") %>)">
                                            <i class="fas fa-syringe"></i>
                                        </button>
                                        <a href="historial-vacunacion?id=<%= alerta.get("id_nino") %>"
                                           class="btn btn-outline-info btn-sm">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <% } %>

            <!-- Próximas Vacunas -->
            <%
                List<Map<String, Object>> proximasVacunas = (List<Map<String, Object>>) request.getAttribute("proximasVacunas");
                if (proximasVacunas != null && !proximasVacunas.isEmpty()) {
            %>
            <div class="row mb-4">
                <div class="col-12">
                    <h3 class="text-info">
                        <i class="fas fa-calendar me-2"></i>Próximas Vacunas (30 días)
                    </h3>
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead class="table-dark">
                            <tr>
                                <th>Niño</th>
                                <th>Vacuna</th>
                                <th>Fecha Recomendada</th>
                                <th>Días Restantes</th>
                                <th>Acciones</th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (Map<String, Object> alerta : proximasVacunas) { %>
                            <tr>
                                <td>
                                    <strong><%= alerta.get("nombre_nino") %></strong>
                                    <br>
                                    <small class="text-muted"><%= alerta.get("cedula") %></small>
                                </td>
                                <td><%= alerta.get("nombre_vacuna") %></td>
                                <td><%= alerta.get("fecha_recomendada") %></td>
                                <td>
                                            <span class="badge bg-info">
                                                <%= alerta.get("dias_hasta_vacuna") %> días
                                            </span>
                                </td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <button class="btn btn-outline-success btn-sm"
                                                onclick="registrarVacuna(<%= alerta.get("id_nino") %>, <%= alerta.get("id_vacuna") %>)">
                                            <i class="fas fa-syringe"></i>
                                        </button>
                                        <button class="btn btn-outline-warning btn-sm"
                                                onclick="programarRecordatorio(<%= alerta.get("id_nino") %>, <%= alerta.get("id_vacuna") %>)">
                                            <i class="fas fa-bell"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <% } %>

            <!-- Mensaje si no hay alertas -->
            <% if (((Integer) request.getAttribute("totalAlertas")) == 0) { %>
            <div class="row">
                <div class="col-12">
                    <div class="text-center py-5">
                        <i class="fas fa-check-circle fa-4x text-success mb-3"></i>
                        <h3 class="text-success">¡Excelente!</h3>
                        <p class="text-muted">No hay alertas pendientes en este momento.</p>
                        <p class="text-muted">Todos los esquemas de vacunación están al día.</p>
                    </div>
                </div>
            </div>
            <% } %>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function actualizarAlertas() {
        location.reload();
    }

    function registrarVacuna(idNino, idVacuna) {
        // Redirigir al formulario de registro con datos prellenados
        window.location.href = `registro-vacunacion?idNino=${idNino}&idVacuna=${idVacuna}`;
    }

    function planificarVacunas(idNino) {
        // Redirigir al historial para ver el esquema completo
        window.location.href = `historial-vacunacion?id=${idNino}&accion=planificar`;
    }

    function programarRecordatorio(idNino, idVacuna) {
        alert('Funcionalidad de recordatorios en desarrollo');
    }
</script>
</body>
</html>
