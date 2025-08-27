<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= request.getAttribute("tituloReporte") %> - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
        }
        .report-header {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            border-radius: 15px;
            padding: 2rem;
            margin-bottom: 2rem;
        }
        .data-table {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .export-buttons {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 2rem;
        }
        @media print {
            .sidebar, .export-buttons, .btn-toolbar { display: none !important; }
            .col-md-9 { width: 100% !important; margin: 0 !important; }
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse d-print-none">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <i class="fas fa-file-alt fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Reporte Detallado</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="<%= (Integer) session.getAttribute("rol") == 2 ? "dashboard-medico" : "dashboard-admin" %>">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="reportes">
                            <i class="fas fa-chart-bar me-2"></i>Reportes
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="#">
                            <i class="fas fa-file-alt me-2"></i>Reporte Actual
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
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom d-print-none">
                <h1 class="h2">
                    <i class="fas fa-file-alt me-2"></i>Reporte Detallado
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <a href="reportes" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Volver a Reportes
                        </a>
                        <button type="button" class="btn btn-outline-primary" onclick="window.print()">
                            <i class="fas fa-print me-2"></i>Imprimir
                        </button>
                    </div>
                </div>
            </div>

            <!-- Header del reporte -->
            <div class="report-header text-center">
                <h2 class="mb-3">
                    <i class="fas fa-chart-line me-2"></i>
                    <%= request.getAttribute("tituloReporte") %>
                </h2>
                <div class="row">
                    <div class="col-md-6">
                        <p class="mb-1">
                            <i class="fas fa-calendar me-2"></i>
                            <strong>Fecha de Generación:</strong> <%= new java.util.Date() %>
                        </p>
                    </div>
                    <div class="col-md-6">
                        <p class="mb-1">
                            <i class="fas fa-user me-2"></i>
                            <strong>Generado por:</strong> <%= session.getAttribute("nombreCompleto") %>
                        </p>
                    </div>
                </div>
                <% if (request.getAttribute("fechaInicio") != null && request.getAttribute("fechaFin") != null) { %>
                <div class="mt-2">
                        <span class="badge bg-light text-dark fs-6">
                            <i class="fas fa-calendar-alt me-2"></i>
                            Período: <%= request.getAttribute("fechaInicio") %> - <%= request.getAttribute("fechaFin") %>
                        </span>
                </div>
                <% } %>
            </div>

            <!-- Botones de exportación -->
            <div class="export-buttons text-center d-print-none">
                <h5 class="mb-3">
                    <i class="fas fa-download me-2"></i>Exportar Reporte
                </h5>
                <div class="btn-group" role="group">
                    <button type="button" class="btn btn-outline-danger" onclick="exportarPDF()">
                        <i class="fas fa-file-pdf me-2"></i>Descargar PDF
                    </button>
                    <button type="button" class="btn btn-outline-success" onclick="exportarExcel()">
                        <i class="fas fa-file-excel me-2"></i>Descargar Excel
                    </button>
                    <button type="button" class="btn btn-outline-primary" onclick="window.print()">
                        <i class="fas fa-print me-2"></i>Imprimir
                    </button>
                </div>
            </div>

            <!-- Contenido del reporte -->
            <div class="data-table">
                <%
                    List<Map<String, Object>> datosReporte = (List<Map<String, Object>>) request.getAttribute("datosReporte");
                    String tituloReporte = (String) request.getAttribute("tituloReporte");

                    if (datosReporte != null && !datosReporte.isEmpty()) {
                        if ("Reporte de Cobertura Vacunal".equals(tituloReporte)) {
                %>
                <!-- Reporte de Cobertura Vacunal -->
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead class="table-dark">
                        <tr>
                            <th>Vacuna</th>
                            <th>Niños Elegibles</th>
                            <th>Niños Vacunados</th>
                            <th>Porcentaje de Cobertura</th>
                            <th>Estado</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% for (Map<String, Object> fila : datosReporte) {
                            double porcentaje = Double.parseDouble(fila.get("porcentaje_cobertura").toString());
                            String estadoColor = porcentaje >= 90 ? "success" : porcentaje >= 70 ? "warning" : "danger";
                            String estadoTexto = porcentaje >= 90 ? "Óptima" : porcentaje >= 70 ? "Aceptable" : "Deficiente";
                        %>
                        <tr>
                            <td><strong><%= fila.get("vacuna") %></strong></td>
                            <td><%= fila.get("ninos_elegibles") %></td>
                            <td><%= fila.get("ninos_vacunados") %></td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <div class="progress flex-grow-1 me-2" style="height: 20px;">
                                        <div class="progress-bar bg-<%= estadoColor %>"
                                             role="progressbar"
                                             style="width: <%= porcentaje %>%">
                                            <%= String.format("%.1f", porcentaje) %>%
                                        </div>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <span class="badge bg-<%= estadoColor %>"><%= estadoTexto %></span>
                            </td>
                        </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>

                <% } else if ("Reporte de Vacunación por Período".equals(tituloReporte)) { %>
                <!-- Reporte por Período -->
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead class="table-dark">
                        <tr>
                            <th>Fecha</th>
                            <th>Vacuna</th>
                            <th>Cantidad Aplicada</th>
                            <th>Niños Diferentes</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% for (Map<String, Object> fila : datosReporte) { %>
                        <tr>
                            <td><%= fila.get("fecha") %></td>
                            <td><strong><%= fila.get("vacuna") %></strong></td>
                            <td>
                                        <span class="badge bg-primary fs-6">
                                            <%= fila.get("cantidad_aplicada") %>
                                        </span>
                            </td>
                            <td><%= fila.get("ninos_diferentes") %></td>
                        </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>

                <% } else if ("Reporte de Niños con Esquemas Incompletos".equals(tituloReporte)) { %>
                <!-- Reporte de Esquemas Incompletos -->
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead class="table-dark">
                        <tr>
                            <th>Niño</th>
                            <th>Cédula</th>
                            <th>Edad (meses)</th>
                            <th>Vacunas Esperadas</th>
                            <th>Vacunas Completas</th>
                            <th>% Completado</th>
                            <th>Prioridad</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% for (Map<String, Object> fila : datosReporte) {
                            double porcentaje = Double.parseDouble(fila.get("porcentaje_completado").toString());
                            String prioridadColor = porcentaje < 25 ? "danger" : porcentaje < 50 ? "warning" : "info";
                            String prioridadTexto = porcentaje < 25 ? "CRÍTICA" : porcentaje < 50 ? "ALTA" : "MEDIA";
                        %>
                        <tr>
                            <td><strong><%= fila.get("nombre_completo") %></strong></td>
                            <td><%= fila.get("cedula") %></td>
                            <td><%= fila.get("edad_meses") %></td>
                            <td><%= fila.get("vacunas_esperadas") %></td>
                            <td><%= fila.get("vacunas_completas") %></td>
                            <td>
                                <div class="progress" style="height: 20px;">
                                    <div class="progress-bar bg-<%= prioridadColor %>"
                                         role="progressbar"
                                         style="width: <%= porcentaje %>%">
                                        <%= String.format("%.1f", porcentaje) %>%
                                    </div>
                                </div>
                            </td>
                            <td>
                                <span class="badge bg-<%= prioridadColor %>"><%= prioridadTexto %></span>
                            </td>
                        </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>

                <% } else if ("Reporte de Vacunas Más Aplicadas".equals(tituloReporte)) { %>
                <!-- Reporte de Vacunas Más Aplicadas -->
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead class="table-dark">
                        <tr>
                            <th>Posición</th>
                            <th>Vacuna</th>
                            <th>Descripción</th>
                            <th>Total Aplicaciones</th>
                            <th>Niños Diferentes</th>
                            <th>Dosis Promedio</th>
                            <th>Período</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% for (int i = 0; i < datosReporte.size(); i++) {
                            Map<String, Object> fila = datosReporte.get(i);
                        %>
                        <tr>
                            <td>
                                        <span class="badge bg-<%= i < 3 ? "warning" : "secondary" %> fs-6">
                                            #<%= i + 1 %>
                                        </span>
                            </td>
                            <td><strong><%= fila.get("vacuna") %></strong></td>
                            <td><%= fila.get("descripcion") %></td>
                            <td>
                                        <span class="badge bg-primary fs-6">
                                            <%= fila.get("total_aplicaciones") %>
                                        </span>
                            </td>
                            <td><%= fila.get("ninos_diferentes") %></td>
                            <td><%= fila.get("dosis_promedio") %></td>
                            <td>
                                <small>
                                    <%= fila.get("primera_aplicacion") %> -
                                    <%= fila.get("ultima_aplicacion") %>
                                </small>
                            </td>
                        </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
                <% } %>

                <% } else { %>
                <!-- Sin datos -->
                <div class="text-center py-5">
                    <i class="fas fa-chart-bar fa-4x text-muted mb-4"></i>
                    <h4 class="text-muted">No hay datos disponibles</h4>
                    <p class="text-muted">No se encontraron datos para generar este reporte.</p>
                    <a href="reportes" class="btn btn-primary">
                        <i class="fas fa-arrow-left me-2"></i>Volver a Reportes
                    </a>
                </div>
                <% } %>
            </div>

            <!-- Resumen estadístico -->
            <% if (datosReporte != null && !datosReporte.isEmpty()) { %>
            <div class="row mt-4">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-chart-pie me-2"></i>Resumen Estadístico
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="row text-center">
                                <div class="col-md-3">
                                    <div class="border-end">
                                        <h4 class="text-primary"><%= datosReporte.size() %></h4>
                                        <p class="text-muted mb-0">Total de Registros</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="border-end">
                                        <h4 class="text-success">
                                            <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(new java.util.Date()) %>
                                        </h4>
                                        <p class="text-muted mb-0">Fecha de Generación</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="border-end">
                                        <h4 class="text-info">
                                            <%= new java.text.SimpleDateFormat("HH:mm:ss").format(new java.util.Date()) %>
                                        </h4>
                                        <p class="text-muted mb-0">Hora de Generación</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <h4 class="text-warning">
                                        <%= session.getAttribute("rol").equals(2) ? "Médico" : "Administrador" %>
                                    </h4>
                                    <p class="text-muted mb-0">Tipo de Usuario</p>
                                </div>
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
    function exportarPDF() {
        const url = new URL(window.location.href);
        url.searchParams.set('formato', 'pdf');
        window.location.href = url.toString();
    }

    function exportarExcel() {
        const url = new URL(window.location.href);
        url.searchParams.set('formato', 'excel');
        window.location.href = url.toString();
    }

    // Mejorar la impresión
    window.addEventListener('beforeprint', function() {
        document.title = '<%= request.getAttribute("tituloReporte") %> - ' + new Date().toLocaleDateString();
    });

    // Mostrar mensaje de carga al exportar
    document.addEventListener('DOMContentLoaded', function() {
        const exportButtons = document.querySelectorAll('[onclick*="exportar"]');
        exportButtons.forEach(button => {
            button.addEventListener('click', function() {
                const originalText = this.innerHTML;
                this.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Generando...';
                this.disabled = true;

                setTimeout(() => {
                    this.innerHTML = originalText;
                    this.disabled = false;
                }, 3000);
            });
        });
    });
</script>
</body>
</html>
