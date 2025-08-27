<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Properties" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Configuración del Sistema - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block bg-light sidebar collapse">
            <div class="position-sticky pt-3">
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard-admin">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="admin/usuarios">
                            <i class="fas fa-users me-2"></i>Gestión de Usuarios
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="admin/vacunas">
                            <i class="fas fa-syringe me-2"></i>Gestión de Vacunas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="admin/configuracion">
                            <i class="fas fa-cog me-2"></i>Configuración
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logout">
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
                    <i class="fas fa-cog me-2"></i>Configuración del Sistema
                </h1>
            </div>

            <!-- Mensajes -->
            <% if (request.getParameter("exito") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle me-2"></i><%= request.getParameter("exito") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i><%= request.getParameter("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <% Properties config = (Properties) request.getAttribute("configuracion"); %>

            <form method="post">
                <div class="row">
                    <!-- Configuración General -->
                    <div class="col-md-6 mb-4">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="mb-0">
                                    <i class="fas fa-info-circle me-2"></i>Configuración General
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <label for="sistemaNombre" class="form-label">Nombre del Sistema</label>
                                    <input type="text" class="form-control" id="sistemaNombre" name="sistemaNombre"
                                           value="<%= config.getProperty("sistema.nombre") %>">
                                </div>

                                <div class="mb-3">
                                    <label for="sesionTimeout" class="form-label">Tiempo de Sesión (minutos)</label>
                                    <input type="number" class="form-control" id="sesionTimeout" name="sesionTimeout"
                                           value="<%= config.getProperty("sesion.timeout") %>" min="5" max="120">
                                </div>

                                <div class="mb-3">
                                    <label for="passwordLongitud" class="form-label">Longitud Mínima de Contraseña</label>
                                    <input type="number" class="form-control" id="passwordLongitud" name="passwordLongitud"
                                           value="<%= config.getProperty("password.longitud_minima") %>" min="4" max="20">
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Notificaciones -->
                    <div class="col-md-6 mb-4">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="mb-0">
                                    <i class="fas fa-bell me-2"></i>Notificaciones
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="form-check mb-3">
                                    <input class="form-check-input" type="checkbox" id="notificacionesEmail" name="notificacionesEmail"
                                        <%= "true".equals(config.getProperty("notificaciones.email")) ? "checked" : "" %>>
                                    <label class="form-check-label" for="notificacionesEmail">
                                        <i class="fas fa-envelope me-2"></i>Notificaciones por Email
                                    </label>
                                </div>

                                <div class="form-check mb-3">
                                    <input class="form-check-input" type="checkbox" id="notificacionesSms" name="notificacionesSms"
                                        <%= "true".equals(config.getProperty("notificaciones.sms")) ? "checked" : "" %>>
                                    <label class="form-check-label" for="notificacionesSms">
                                        <i class="fas fa-sms me-2"></i>Notificaciones por SMS
                                    </label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Backup -->
                    <div class="col-md-6 mb-4">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="mb-0">
                                    <i class="fas fa-database me-2"></i>Respaldo de Datos
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="form-check mb-3">
                                    <input class="form-check-input" type="checkbox" id="backupAutomatico" name="backupAutomatico"
                                        <%= "true".equals(config.getProperty("backup.automatico")) ? "checked" : "" %>>
                                    <label class="form-check-label" for="backupAutomatico">
                                        Backup Automático
                                    </label>
                                </div>

                                <div class="mb-3">
                                    <label for="backupFrecuencia" class="form-label">Frecuencia de Backup</label>
                                    <select class="form-select" id="backupFrecuencia" name="backupFrecuencia">
                                        <option value="diario" <%= "diario".equals(config.getProperty("backup.frecuencia")) ? "selected" : "" %>>Diario</option>
                                        <option value="semanal" <%= "semanal".equals(config.getProperty("backup.frecuencia")) ? "selected" : "" %>>Semanal</option>
                                        <option value="mensual" <%= "mensual".equals(config.getProperty("backup.frecuencia")) ? "selected" : "" %>>Mensual</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Reportes -->
                    <div class="col-md-6 mb-4">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="mb-0">
                                    <i class="fas fa-chart-bar me-2"></i>Reportes
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <label for="reportesFormato" class="form-label">Formato por Defecto</label>
                                    <select class="form-select" id="reportesFormato" name="reportesFormato">
                                        <option value="PDF" <%= "PDF".equals(config.getProperty("reportes.formato_defecto")) ? "selected" : "" %>>PDF</option>
                                        <option value="Excel" <%= "Excel".equals(config.getProperty("reportes.formato_defecto")) ? "selected" : "" %>>Excel</option>
                                        <option value="CSV" <%= "CSV".equals(config.getProperty("reportes.formato_defecto")) ? "selected" : "" %>>CSV</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="d-grid gap-2 d-md-flex justify-content-md-end mb-4">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save me-2"></i>Guardar Configuración
                    </button>
                </div>
            </form>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
