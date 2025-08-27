<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Módulo de Reportes - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        }
        .report-card {
            border-left: 4px solid #28a745;
            transition: transform 0.2s;
            cursor: pointer;
        }
        .report-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .chart-container {
            position: relative;
            height: 300px;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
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
                    <i class="fas fa-chart-bar fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Módulo de Reportes</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="<%= (Integer) session.getAttribute("rol") == 2 ? "dashboard-medico" : "dashboard-admin" %>">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="reportes">
                            <i class="fas fa-chart-bar me-2"></i>Reportes
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i>Gestión de Niños
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="alertas">
                            <i class="fas fa-bell me-2"></i>Alertas
                        </a>
                    </li>
                    <% if ((Integer) session.getAttribute("rol") == 3) { %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="auditoria">
                            <i class="fas fa-history me-2"></i>Auditoría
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
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">
                    <i class="fas fa-chart-line me-2"></i>Módulo de Reportes
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <button type="button" class="btn btn-outline-primary" onclick="actualizarReportes()">
                            <i class="fas fa-sync-alt me-2"></i>Actualizar
                        </button>
                    </div>
                </div>
            </div>

            <!-- Estadísticas generales -->
            <% Map<String, Object> estadisticas = (Map<String, Object>) request.getAttribute("estadisticas"); %>
            <div class="row mb-4">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-tachometer-alt me-2"></i>Estadísticas Generales del Sistema
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="stats-grid">
                                <div class="text-center">
                                    <i class="fas fa-child fa-2x text-primary mb-2"></i>
                                    <h3><%= estadisticas.get("total_ninos") %></h3>
                                    <p class="text-muted mb-0">Niños Registrados</p>
                                </div>
                                <div class="text-center">
                                    <i class="fas fa-syringe fa-2x text-success mb-2"></i>
                                    <h3><%= estadisticas.get("total_vacunas_aplicadas") %></h3>
                                    <p class="text-muted mb-0">Vacunas Aplicadas</p>
                                </div>
                                <div class="text-center">
                                    <i class="fas fa-calendar-day fa-2x text-info mb-2"></i>
                                    <h3><%= estadisticas.get("vacunas_hoy") %></h3>
                                    <p class="text-muted mb-0">Vacunas Hoy</p>
                                </div>
                                <div class="text-center">
                                    <i class="fas fa-chart-pie fa-2x text-warning mb-2"></i>
                                    <h3><%= String.format("%.1f", estadisticas.get("cobertura_promedio")) %>%</h3>
                                    <p class="text-muted mb-0">Cobertura Promedio</p>
                                </div>
                                <div class="text-center">
                                    <i class="fas fa-check-circle fa-2x text-success mb-2"></i>
                                    <h3><%= estadisticas.get("esquemas_completos") %></h3>
                                    <p class="text-muted mb-0">Esquemas Completos</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tipos de reportes disponibles -->
            <div class="row mb-4">
                <div class="col-12">
                    <h3 class="mb-3">
                        <i class="fas fa-file-alt me-2"></i>Reportes Disponibles
                    </h3>
                    <div class="row">
                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card report-card h-100" onclick="generarReporte('cobertura')">
                                <div class="card-body text-center">
                                    <i class="fas fa-chart-pie fa-3x text-primary mb-3"></i>
                                    <h5 class="card-title">Cobertura Vacunal</h5>
                                    <p class="card-text">Análisis de cobertura por vacuna y porcentajes de inmunización</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card report-card h-100" onclick="mostrarModalPeriodo()">
                                <div class="card-body text-center">
                                    <i class="fas fa-calendar-alt fa-3x text-success mb-3"></i>
                                    <h5 class="card-title">Vacunación por Período</h5>
                                    <p class="card-text">Reporte de vacunas aplicadas en un rango de fechas específico</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card report-card h-100" onclick="generarReporte('sin-vacunar')">
                                <div class="card-body text-center">
                                    <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
                                    <h5 class="card-title">Esquemas Incompletos</h5>
                                    <p class="card-text">Niños con esquemas de vacunación atrasados o incompletos</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card report-card h-100" onclick="generarReporte('mas-aplicadas')">
                                <div class="card-body text-center">
                                    <i class="fas fa-syringe fa-3x text-info mb-3"></i>
                                    <h5 class="card-title">Vacunas Más Aplicadas</h5>
                                    <p class="card-text">Ranking de vacunas más utilizadas y estadísticas de aplicación</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card report-card h-100" onclick="generarReporte('edades')">
                                <div class="card-body text-center">
                                    <i class="fas fa-users fa-3x text-secondary mb-3"></i>
                                    <h5 class="card-title">Análisis por Edades</h5>
                                    <p class="card-text">Distribución de vacunación por grupos etarios</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card report-card h-100" onclick="generarReportePersonalizado()">
                                <div class="card-body text-center">
                                    <i class="fas fa-cogs fa-3x text-dark mb-3"></i>
                                    <h5 class="card-title">Reporte Personalizado</h5>
                                    <p class="card-text">Crear reporte con filtros y parámetros específicos</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Gráfico de cobertura vacunal -->
            <div class="row mb-4">
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-chart-bar me-2"></i>Cobertura Vacunal por Vacuna
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="chart-container">
                                <canvas id="coberturaChart"></canvas>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-list me-2"></i>Top Vacunas
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
                                List<Map<String, Object>> coberturaVacunal = (List<Map<String, Object>>) request.getAttribute("coberturaVacunal");
                                if (coberturaVacunal != null && !coberturaVacunal.isEmpty()) {
                                    for (int i = 0; i < Math.min(5, coberturaVacunal.size()); i++) {
                                        Map<String, Object> vacuna = coberturaVacunal.get(i);
                            %>
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <span class="fw-bold"><%= vacuna.get("vacuna") %></span>
                                <span class="badge bg-<%= Double.parseDouble(vacuna.get("porcentaje_cobertura").toString()) >= 90 ? "success" : Double.parseDouble(vacuna.get("porcentaje_cobertura").toString()) >= 70 ? "warning" : "danger" %>">
                                        <%= String.format("%.1f", vacuna.get("porcentaje_cobertura")) %>%
                                    </span>
                            </div>
                            <div class="progress mb-3" style="height: 6px;">
                                <div class="progress-bar bg-<%= Double.parseDouble(vacuna.get("porcentaje_cobertura").toString()) >= 90 ? "success" : Double.parseDouble(vacuna.get("porcentaje_cobertura").toString()) >= 70 ? "warning" : "danger" %>"
                                     role="progressbar"
                                     style="width: <%= vacuna.get("porcentaje_cobertura") %>%">
                                </div>
                            </div>
                            <% } } %>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Vacunas más aplicadas -->
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-trophy me-2"></i>Vacunas Más Aplicadas
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
                                List<Map<String, Object>> vacunasMasAplicadas = (List<Map<String, Object>>) request.getAttribute("vacunasMasAplicadas");
                                if (vacunasMasAplicadas != null && !vacunasMasAplicadas.isEmpty()) {
                            %>
                            <div class="table-responsive">
                                <table class="table table-hover">
                                    <thead class="table-dark">
                                    <tr>
                                        <th>Posición</th>
                                        <th>Vacuna</th>
                                        <th>Total Aplicaciones</th>
                                        <th>Niños Diferentes</th>
                                        <th>Dosis Promedio</th>
                                        <th>Período</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <% for (int i = 0; i < Math.min(10, vacunasMasAplicadas.size()); i++) {
                                        Map<String, Object> vacuna = vacunasMasAplicadas.get(i);
                                    %>
                                    <tr>
                                        <td>
                                                    <span class="badge bg-<%= i < 3 ? "warning" : "secondary" %> fs-6">
                                                        #<%= i + 1 %>
                                                    </span>
                                        </td>
                                        <td>
                                            <strong><%= vacuna.get("vacuna") %></strong>
                                            <br>
                                            <small class="text-muted"><%= vacuna.get("descripcion") %></small>
                                        </td>
                                        <td>
                                                    <span class="badge bg-primary fs-6">
                                                        <%= vacuna.get("total_aplicaciones") %>
                                                    </span>
                                        </td>
                                        <td><%= vacuna.get("ninos_diferentes") %></td>
                                        <td><%= vacuna.get("dosis_promedio") %></td>
                                        <td>
                                            <small>
                                                <%= vacuna.get("primera_aplicacion") %> -
                                                <%= vacuna.get("ultima_aplicacion") %>
                                            </small>
                                        </td>
                                    </tr>
                                    <% } %>
                                    </tbody>
                                </table>
                            </div>
                            <% } else { %>
                            <div class="text-center py-3">
                                <i class="fas fa-chart-bar fa-3x text-muted mb-3"></i>
                                <p class="text-muted">No hay datos de vacunas aplicadas</p>
                            </div>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<!-- Modal para reporte por período -->
<div class="modal fade" id="modalPeriodo" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-calendar-alt me-2"></i>Reporte por Período
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="get" action="reportes">
                <div class="modal-body">
                    <input type="hidden" name="tipo" value="periodo">

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="fechaInicio" class="form-label">Fecha Inicio</label>
                            <input type="date" class="form-control" id="fechaInicio" name="fechaInicio" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="fechaFin" class="form-label">Fecha Fin</label>
                            <input type="date" class="form-control" id="fechaFin" name="fechaFin" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="formato" class="form-label">Formato de Salida</label>
                        <select class="form-select" id="formato" name="formato">
                            <option value="html">Ver en Pantalla</option>
                            <option value="pdf">Descargar PDF</option>
                            <option value="excel">Descargar Excel</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="fas fa-times me-2"></i>Cancelar
                    </button>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-chart-bar me-2"></i>Generar Reporte
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Gráfico de cobertura vacunal
    const ctx = document.getElementById('coberturaChart').getContext('2d');
    const coberturaData = [
        <% if (coberturaVacunal != null) {
            for (int i = 0; i < Math.min(8, coberturaVacunal.size()); i++) {
                Map<String, Object> vacuna = coberturaVacunal.get(i);
                if (i > 0) out.print(",");
        %>
        {
            label: '<%= vacuna.get("vacuna") %>',
            data: <%= vacuna.get("porcentaje_cobertura") %>
        }
        <% } } %>
    ];

    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: coberturaData.map(item => item.label),
            datasets: [{
                label: 'Cobertura (%)',
                data: coberturaData.map(item => item.data),
                backgroundColor: coberturaData.map(item =>
                    item.data >= 90 ? '#28a745' :
                        item.data >= 70 ? '#ffc107' : '#dc3545'
                ),
                borderColor: coberturaData.map(item =>
                    item.data >= 90 ? '#1e7e34' :
                        item.data >= 70 ? '#e0a800' : '#c82333'
                ),
                borderWidth: 1
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: {
                y: {
                    beginAtZero: true,
                    max: 100,
                    ticks: {
                        callback: function(value) {
                            return value + '%';
                        }
                    }
                }
            },
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    callbacks: {
                        label: function(context) {
                            return 'Cobertura: ' + context.parsed.y + '%';
                        }
                    }
                }
            }
        }
    });

    function actualizarReportes() {
        location.reload();
    }

    function generarReporte(tipo) {
        window.location.href = `reportes?tipo=${tipo}`;
    }

    function mostrarModalPeriodo() {
        new bootstrap.Modal(document.getElementById('modalPeriodo')).show();
    }

    function generarReportePersonalizado() {
        alert('Funcionalidad de reportes personalizados en desarrollo');
    }

    // Establecer fechas por defecto
    document.addEventListener('DOMContentLoaded', function() {
        const hoy = new Date();
        const hace30Dias = new Date();
        hace30Dias.setDate(hoy.getDate() - 30);

        document.getElementById('fechaInicio').value = hace30Dias.toISOString().split('T')[0];
        document.getElementById('fechaFin').value = hoy.toISOString().split('T')[0];
    });
</script>
</body>
</html>
