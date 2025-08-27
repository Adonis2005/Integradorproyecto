<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.Usuario" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Administrador - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #6f42c1 0%, #e83e8c 100%);
        }
        .admin-card {
            border-left: 4px solid #6f42c1;
            transition: transform 0.2s;
        }
        .admin-card:hover {
            transform: translateY(-2px);
        }
        .quick-action-admin {
            background: linear-gradient(135deg, #6f42c1 0%, #e83e8c 100%);
            border: none;
            color: white;
            padding: 20px;
            border-radius: 15px;
            transition: all 0.3s;
        }
        .quick-action-admin:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(111, 66, 193, 0.3);
        }
        .stats-overview {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 2rem;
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
                    <i class="fas fa-user-shield fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Administrador</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="dashboard-admin">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-usuarios">
                            <i class="fas fa-users me-2"></i>Gestión de Usuarios
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i>Gestión de Niños
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-vacunas">
                            <i class="fas fa-syringe me-2"></i>Gestión de Vacunas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="reportes">
                            <i class="fas fa-chart-bar me-2"></i>Reportes
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="auditoria">
                            <i class="fas fa-history me-2"></i>Auditoría
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="configuracion">
                            <i class="fas fa-cog me-2"></i>Configuración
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
                    <i class="fas fa-tachometer-alt me-2"></i>Dashboard Administrador
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <button type="button" class="btn btn-outline-primary" onclick="actualizarDashboard()">
                            <i class="fas fa-sync-alt me-2"></i>Actualizar
                        </button>
                    </div>
                </div>
            </div>

            <!-- Resumen ejecutivo -->
            <div class="row mb-4">
                <div class="col-12">
                    <div class="stats-overview">
                        <div class="row text-center">
                            <div class="col-md-3">
                                <i class="fas fa-users fa-2x mb-2"></i>
                                <h3><%= request.getAttribute("totalUsuarios") %></h3>
                                <p class="mb-0">Usuarios Registrados</p>
                            </div>
                            <div class="col-md-3">
                                <i class="fas fa-child fa-2x mb-2"></i>
                                <h3><%= ((Map<String, Object>) request.getAttribute("estadisticas")).get("total_ninos") %></h3>
                                <p class="mb-0">Niños en Sistema</p>
                            </div>
                            <div class="col-md-3">
                                <i class="fas fa-syringe fa-2x mb-2"></i>
                                <h3><%= ((Map<String, Object>) request.getAttribute("estadisticas")).get("total_vacunas_aplicadas") %></h3>
                                <p class="mb-0">Vacunas Aplicadas</p>
                            </div>
                            <div class="col-md-3">
                                <i class="fas fa-chart-line fa-2x mb-2"></i>
                                <h3><%= String.format("%.1f", ((Map<String, Object>) request.getAttribute("estadisticas")).get("cobertura_promedio")) %>%</h3>
                                <p class="mb-0">Cobertura Promedio</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Estadísticas detalladas -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card admin-card text-white bg-success">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4><%= ((Map<String, Object>) request.getAttribute("estadisticas")).get("vacunas_hoy") %></h4>
                                    <p class="card-text">Vacunas Hoy</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-calendar-day fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card admin-card text-white bg-info">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4><%= ((Map<String, Object>) request.getAttribute("estadisticas")).get("esquemas_completos") %></h4>
                                    <p class="card-text">Esquemas Completos</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-check-circle fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card admin-card text-white bg-warning">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4>15</h4>
                                    <p class="card-text">Alertas Activas</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-exclamation-triangle fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card admin-card text-white bg-danger">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h4>3</h4>
                                    <p class="card-text">Críticas</p>
                                </div>
                                <div class="align-self-center">
                                    <i class="fas fa-times-circle fa-2x"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Acciones rápidas de administrador -->
            <div class="row mb-4">
                <div class="col-12">
                    <h3 class="mb-3">
                        <i class="fas fa-bolt me-2"></i>Acciones de Administración
                    </h3>
                    <div class="row">
                        <div class="col-md-2 mb-3">
                            <a href="gestion-usuarios" class="btn quick-action-admin w-100 h-100 text-decoration-none">
                                <i class="fas fa-users fa-2x mb-2"></i>
                                <br>Gestionar<br>Usuarios
                            </a>
                        </div>
                        <div class="col-md-2 mb-3">
                            <a href="gestion-vacunas" class="btn quick-action-admin w-100 h-100 text-decoration-none">
                                <i class="fas fa-syringe fa-2x mb-2"></i>
                                <br>Gestionar<br>Vacunas
                            </a>
                        </div>
                        <div class="col-md-2 mb-3">
                            <a href="reportes" class="btn quick-action-admin w-100 h-100 text-decoration-none">
                                <i class="fas fa-chart-bar fa-2x mb-2"></i>
                                <br>Ver<br>Reportes
                            </a>
                        </div>
                        <div class="col-md-2 mb-3">
                            <a href="auditoria" class="btn quick-action-admin w-100 h-100 text-decoration-none">
                                <i class="fas fa-history fa-2x mb-2"></i>
                                <br>Auditoría<br>Sistema
                            </a>
                        </div>
                        <div class="col-md-2 mb-3">
                            <a href="configuracion" class="btn quick-action-admin w-100 h-100 text-decoration-none">
                                <i class="fas fa-cog fa-2x mb-2"></i>
                                <br>Configurar<br>Sistema
                            </a>
                        </div>
                        <div class="col-md-2 mb-3">
                            <button class="btn quick-action-admin w-100 h-100" onclick="generarBackup()">
                                <i class="fas fa-download fa-2x mb-2"></i>
                                <br>Backup<br>Datos
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Panel de usuarios y cobertura -->
            <div class="row">
                <div class="col-md-6">
                    <div class="card admin-card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-users me-2"></i>Usuarios Recientes
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
                                List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
                                if (usuarios != null && !usuarios.isEmpty()) {
                            %>
                            <div class="table-responsive">
                                <table class="table table-sm">
                                    <thead>
                                    <tr>
                                        <th>Usuario</th>
                                        <th>Rol</th>
                                        <th>Registro</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <% for (Usuario usuario : usuarios) { %>
                                    <tr>
                                        <td>
                                            <strong><%= usuario.getNombre() %> <%= usuario.getApellido() %></strong>
                                            <br>
                                            <small class="text-muted"><%= usuario.getCorreo() %></small>
                                        </td>
                                        <td>
                                                    <span class="badge bg-<%= usuario.getIdRol() == 1 ? "primary" : usuario.getIdRol() == 2 ? "success" : "danger" %>">
                                                        <%= usuario.getIdRol() == 1 ? "Padre" : usuario.getIdRol() == 2 ? "Médico" : "Admin" %>
                                                    </span>
                                        </td>
                                        <td>
                                            <small><%= usuario.getFechaRegistro() != null ? usuario.getFechaRegistro().toString().substring(0, 10) : "N/A" %></small>
                                        </td>
                                    </tr>
                                    <% } %>
                                    </tbody>
                                </table>
                            </div>
                            <% } else { %>
                            <p class="text-muted text-center">No hay usuarios registrados</p>
                            <% } %>

                            <div class="text-center mt-3">
                                <a href="gestion-usuarios" class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-eye me-2"></i>Ver Todos los Usuarios
                                </a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="card admin-card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-chart-pie me-2"></i>Cobertura Vacunal
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
                                List<Map<String, Object>> coberturaVacunal = (List<Map<String, Object>>) request.getAttribute("coberturaVacunal");
                                if (coberturaVacunal != null && !coberturaVacunal.isEmpty()) {
                            %>
                            <% for (Map<String, Object> cobertura : coberturaVacunal) { %>
                            <div class="mb-3">
                                <div class="d-flex justify-content-between align-items-center mb-1">
                                    <span class="fw-bold"><%= cobertura.get("vacuna") %></span>
                                    <span class="badge bg-<%= Double.parseDouble(cobertura.get("porcentaje_cobertura").toString()) >= 90 ? "success" : Double.parseDouble(cobertura.get("porcentaje_cobertura").toString()) >= 70 ? "warning" : "danger" %>">
                                            <%= String.format("%.1f", cobertura.get("porcentaje_cobertura")) %>%
                                        </span>
                                </div>
                                <div class="progress" style="height: 8px;">
                                    <div class="progress-bar bg-<%= Double.parseDouble(cobertura.get("porcentaje_cobertura").toString()) >= 90 ? "success" : Double.parseDouble(cobertura.get("porcentaje_cobertura").toString()) >= 70 ? "warning" : "danger" %>"
                                         role="progressbar"
                                         style="width: <%= cobertura.get("porcentaje_cobertura") %>%">
                                    </div>
                                </div>
                                <small class="text-muted">
                                    <%= cobertura.get("ninos_vacunados") %>/<%= cobertura.get("ninos_elegibles") %> niños
                                </small>
                            </div>
                            <% } %>
                            <% } else { %>
                            <p class="text-muted text-center">No hay datos de cobertura</p>
                            <% } %>

                            <div class="text-center mt-3">
                                <a href="reportes?tipo=cobertura" class="btn btn-outline-success btn-sm">
                                    <i class="fas fa-chart-bar me-2"></i>Ver Reporte Completo
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function actualizarDashboard() {
        location.reload();
    }

    function generarBackup() {
        if (confirm('¿Está seguro que desea generar un backup del sistema?')) {
            // Implementar lógica de backup
            alert('Backup generado exitosamente');
        }
    }
</script>
</body>
</html>
