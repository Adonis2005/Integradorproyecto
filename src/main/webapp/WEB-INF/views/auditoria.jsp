<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.Auditoria" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Auditoría - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #6c757d 0%, #495057 100%);
        }
        .audit-card {
            border-left: 4px solid #6c757d;
            transition: transform 0.2s;
        }
        .audit-card:hover {
            transform: translateY(-2px);
        }
        .action-badge {
            font-size: 0.75rem;
            padding: 0.25rem 0.5rem;
        }
        .audit-timeline {
            position: relative;
            padding-left: 2rem;
        }
        .audit-timeline::before {
            content: '';
            position: absolute;
            left: 1rem;
            top: 0;
            bottom: 0;
            width: 2px;
            background: #dee2e6;
        }
        .audit-item {
            position: relative;
            margin-bottom: 1.5rem;
        }
        .audit-marker {
            position: absolute;
            left: -1.5rem;
            width: 1rem;
            height: 1rem;
            border-radius: 50%;
            border: 2px solid #fff;
        }
        .audit-marker.login { background-color: #28a745; }
        .audit-marker.logout { background-color: #dc3545; }
        .audit-marker.insert { background-color: #007bff; }
        .audit-marker.update { background-color: #ffc107; }
        .audit-marker.delete { background-color: #dc3545; }
        .audit-marker.select { background-color: #17a2b8; }

        .search-section {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .stats-card {
            background: linear-gradient(135deg, #6c757d 0%, #495057 100%);
            color: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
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
                    <i class="fas fa-history fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Sistema de Auditoría</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="dashboard-admin">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="auditoria">
                            <i class="fas fa-history me-2"></i>Auditoría
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-usuarios">
                            <i class="fas fa-users me-2"></i>Gestión Usuarios
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="reportes">
                            <i class="fas fa-chart-bar me-2"></i>Reportes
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
                    <i class="fas fa-shield-alt me-2"></i>Sistema de Auditoría
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <button type="button" class="btn btn-outline-primary" onclick="actualizarAuditoria()">
                            <i class="fas fa-sync-alt me-2"></i>Actualizar
                        </button>
                        <button type="button" class="btn btn-outline-warning" onclick="mostrarModalLimpieza()">
                            <i class="fas fa-broom me-2"></i>Limpiar Antiguas
                        </button>
                    </div>
                </div>
            </div>

            <!-- Estadísticas de auditoría -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <i class="fas fa-list fa-2x mb-2"></i>
                        <h3><%= request.getAttribute("totalAuditorias") != null ? request.getAttribute("totalAuditorias") : 0 %></h3>
                        <p class="mb-0">Registros (7 días)</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <i class="fas fa-sign-in-alt fa-2x mb-2"></i>
                        <h3>
                            <%
                                List<Map<String, Object>> estadisticas = (List<Map<String, Object>>) request.getAttribute("estadisticas");
                                int logins = 0;
                                if (estadisticas != null) {
                                    for (Map<String, Object> stat : estadisticas) {
                                        if ("accion".equals(stat.get("tipo")) && "LOGIN".equals(stat.get("nombre"))) {
                                            logins = (Integer) stat.get("total");
                                            break;
                                        }
                                    }
                                }
                            %>
                            <%= logins %>
                        </h3>
                        <p class="mb-0">Inicios de Sesión</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <i class="fas fa-edit fa-2x mb-2"></i>
                        <h3>
                            <%
                                int modificaciones = 0;
                                if (estadisticas != null) {
                                    for (Map<String, Object> stat : estadisticas) {
                                        if ("accion".equals(stat.get("tipo")) && ("INSERT".equals(stat.get("nombre")) || "UPDATE".equals(stat.get("nombre")) || "DELETE".equals(stat.get("nombre")))) {
                                            modificaciones += (Integer) stat.get("total");
                                        }
                                    }
                                }
                            %>
                            <%= modificaciones %>
                        </h3>
                        <p class="mb-0">Modificaciones</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <i class="fas fa-users fa-2x mb-2"></i>
                        <h3>
                            <%
                                List<Auditoria> auditoriasRecientes = (List<Auditoria>) request.getAttribute("auditoriasRecientes");
                                int usuariosActivos = 0;
                                if (auditoriasRecientes != null) {
                                    usuariosActivos = (int) auditoriasRecientes.stream()
                                            .mapToInt(Auditoria::getIdUsuario)
                                            .distinct()
                                            .count();
                                }
                            %>
                            <%= usuariosActivos %>
                        </h3>
                        <p class="mb-0">Usuarios Activos</p>
                    </div>
                </div>
            </div>

            <!-- Sección de búsqueda -->
            <div class="search-section">
                <h4 class="mb-3">
                    <i class="fas fa-search me-2"></i>Búsqueda de Auditorías
                </h4>
                <form method="get" action="auditoria">
                    <input type="hidden" name="accion" value="buscar">
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label for="criterio" class="form-label">Criterio de Búsqueda</label>
                            <select class="form-select" id="criterio" name="criterio" required>
                                <option value="">Seleccionar criterio...</option>
                                <option value="accion" <%= "accion".equals(request.getParameter("criterio")) ? "selected" : "" %>>Acción</option>
                                <option value="tabla" <%= "tabla".equals(request.getParameter("criterio")) ? "selected" : "" %>>Tabla</option>
                                <option value="usuario" <%= "usuario".equals(request.getParameter("criterio")) ? "selected" : "" %>>Usuario</option>
                                <option value="ip" <%= "ip".equals(request.getParameter("criterio")) ? "selected" : "" %>>Dirección IP</option>
                            </select>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="valor" class="form-label">Valor a Buscar</label>
                            <input type="text" class="form-control" id="valor" name="valor"
                                   value="<%= request.getParameter("valor") != null ? request.getParameter("valor") : "" %>"
                                   placeholder="Ingrese el valor a buscar..." required>
                        </div>
                        <div class="col-md-2 mb-3">
                            <label class="form-label">&nbsp;</label>
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-search me-2"></i>Buscar
                            </button>
                        </div>
                    </div>
                </form>

                <% if (request.getAttribute("resultadosBusqueda") != null) { %>
                <div class="alert alert-info mt-3">
                    <i class="fas fa-info-circle me-2"></i>
                    Se encontraron <%= ((List<?>) request.getAttribute("resultadosBusqueda")).size() %> resultados
                    para "<%= request.getAttribute("valorBusqueda") %>" en <%= request.getAttribute("criterioBusqueda") %>.
                </div>
                <% } %>
            </div>

            <!-- Timeline de auditorías -->
            <div class="row">
                <div class="col-12">
                    <div class="card audit-card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-clock me-2"></i>
                                <%= request.getAttribute("resultadosBusqueda") != null ? "Resultados de Búsqueda" : "Actividad Reciente (Últimos 7 días)" %>
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
                                List<Auditoria> auditorias = (List<Auditoria>) request.getAttribute("resultadosBusqueda");
                                if (auditorias == null) {
                                    auditorias = auditoriasRecientes;
                                }

                                if (auditorias != null && !auditorias.isEmpty()) {
                            %>
                            <div class="audit-timeline">
                                <% for (Auditoria auditoria : auditorias) {
                                    String accionLower = auditoria.getAccion().toLowerCase();
                                    String colorAccion = "";
                                    String iconoAccion = "";

                                    switch (accionLower) {
                                        case "login":
                                            colorAccion = "success";
                                            iconoAccion = "sign-in-alt";
                                            break;
                                        case "logout":
                                            colorAccion = "danger";
                                            iconoAccion = "sign-out-alt";
                                            break;
                                        case "insert":
                                            colorAccion = "primary";
                                            iconoAccion = "plus";
                                            break;
                                        case "update":
                                            colorAccion = "warning";
                                            iconoAccion = "edit";
                                            break;
                                        case "delete":
                                            colorAccion = "danger";
                                            iconoAccion = "trash";
                                            break;
                                        default:
                                            colorAccion = "info";
                                            iconoAccion = "eye";
                                    }
                                %>
                                <div class="audit-item">
                                    <div class="audit-marker <%= accionLower %>"></div>
                                    <div class="card mb-2">
                                        <div class="card-body py-2">
                                            <div class="row align-items-center">
                                                <div class="col-md-2">
                                                        <span class="badge bg-<%= colorAccion %> action-badge">
                                                            <i class="fas fa-<%= iconoAccion %> me-1"></i>
                                                            <%= auditoria.getAccion() %>
                                                        </span>
                                                </div>
                                                <div class="col-md-3">
                                                    <strong>Tabla:</strong> <%= auditoria.getTabla() %>
                                                    <% if (auditoria.getRegistroId() != null) { %>
                                                    <br><small class="text-muted">ID: <%= auditoria.getRegistroId() %></small>
                                                    <% } %>
                                                </div>
                                                <div class="col-md-2">
                                                    <small class="text-muted">
                                                        <i class="fas fa-user me-1"></i>
                                                        Usuario ID: <%= auditoria.getIdUsuario() %>
                                                    </small>
                                                </div>
                                                <div class="col-md-2">
                                                    <small class="text-muted">
                                                        <i class="fas fa-globe me-1"></i>
                                                        <%= auditoria.getDireccionIP() != null ? auditoria.getDireccionIP() : "N/A" %>
                                                    </small>
                                                </div>
                                                <div class="col-md-3 text-end">
                                                    <small class="text-muted">
                                                        <i class="fas fa-clock me-1"></i>
                                                        <%= auditoria.getFechaAccion() %>
                                                    </small>
                                                    <br>
                                                    <button class="btn btn-outline-info btn-sm"
                                                            onclick="verDetalles(<%= auditoria.getIdAuditoria() %>)">
                                                        <i class="fas fa-eye me-1"></i>Detalles
                                                    </button>
                                                </div>
                                            </div>

                                            <!-- Detalles expandibles -->
                                            <div class="collapse mt-2" id="detalles<%= auditoria.getIdAuditoria() %>">
                                                <div class="row">
                                                    <% if (auditoria.getValoresAnteriores() != null && !auditoria.getValoresAnteriores().isEmpty()) { %>
                                                    <div class="col-md-6">
                                                        <strong>Valores Anteriores:</strong>
                                                        <pre class="bg-light p-2 rounded"><%= auditoria.getValoresAnteriores() %></pre>
                                                    </div>
                                                    <% } %>
                                                    <% if (auditoria.getValoresNuevos() != null && !auditoria.getValoresNuevos().isEmpty()) { %>
                                                    <div class="col-md-6">
                                                        <strong>Valores Nuevos:</strong>
                                                        <pre class="bg-light p-2 rounded"><%= auditoria.getValoresNuevos() %></pre>
                                                    </div>
                                                    <% } %>
                                                </div>
                                                <% if (auditoria.getUserAgent() != null) { %>
                                                <div class="row mt-2">
                                                    <div class="col-12">
                                                        <strong>User Agent:</strong>
                                                        <small class="text-muted"><%= auditoria.getUserAgent() %></small>
                                                    </div>
                                                </div>
                                                <% } %>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <% } %>
                            </div>
                            <% } else { %>
                            <div class="text-center py-5">
                                <i class="fas fa-history fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">No hay registros de auditoría</h5>
                                <p class="text-muted">Los registros de actividad aparecerán aquí cuando se realicen acciones en el sistema.</p>
                            </div>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Estadísticas por acción y tabla -->
            <% if (estadisticas != null && !estadisticas.isEmpty()) { %>
            <div class="row mt-4">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h6 class="mb-0">
                                <i class="fas fa-chart-bar me-2"></i>Estadísticas por Acción
                            </h6>
                        </div>
                        <div class="card-body">
                            <% for (Map<String, Object> stat : estadisticas) {
                                if ("accion".equals(stat.get("tipo"))) {
                            %>
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <span><%= stat.get("nombre") %></span>
                                <span class="badge bg-secondary"><%= stat.get("total") %></span>
                            </div>
                            <% } } %>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h6 class="mb-0">
                                <i class="fas fa-table me-2"></i>Estadísticas por Tabla
                            </h6>
                        </div>
                        <div class="card-body">
                            <% for (Map<String, Object> stat : estadisticas) {
                                if ("tabla".equals(stat.get("tipo"))) {
                            %>
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <span><%= stat.get("nombre") %></span>
                                <span class="badge bg-info"><%= stat.get("total") %></span>
                            </div>
                            <% } } %>
                        </div>
                    </div>
                </div>
            </div>
            <% } %>
        </main>
    </div>
</div>

<!-- Modal para limpieza de auditorías -->
<div class="modal fade" id="modalLimpieza" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-broom me-2"></i>Limpiar Auditorías Antiguas
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="get" action="auditoria">
                <div class="modal-body">
                    <input type="hidden" name="accion" value="limpiar">

                    <div class="alert alert-warning">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        <strong>Advertencia:</strong> Esta acción eliminará permanentemente los registros de auditoría
                        más antiguos que el número de días especificado.
                    </div>

                    <div class="mb-3">
                        <label for="dias" class="form-label">Eliminar registros anteriores a (días):</label>
                        <select class="form-select" id="dias" name="dias" required>
                            <option value="30">30 días</option>
                            <option value="60">60 días</option>
                            <option value="90" selected>90 días</option>
                            <option value="180">180 días</option>
                            <option value="365">1 año</option>
                        </select>
                    </div>

                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="confirmarLimpieza" required>
                        <label class="form-check-label" for="confirmarLimpieza">
                            Confirmo que deseo eliminar los registros antiguos
                        </label>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="fas fa-times me-2"></i>Cancelar
                    </button>
                    <button type="submit" class="btn btn-warning">
                        <i class="fas fa-broom me-2"></i>Limpiar Registros
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function actualizarAuditoria() {
        location.reload();
    }

    function mostrarModalLimpieza() {
        new bootstrap.Modal(document.getElementById('modalLimpieza')).show();
    }

    function verDetalles(idAuditoria) {
        const elemento = document.getElementById('detalles' + idAuditoria);
        const collapse = new bootstrap.Collapse(elemento);
        collapse.toggle();
    }

    // Mostrar mensajes de éxito o error
    <% if (request.getAttribute("exito") != null) { %>
    document.addEventListener('DOMContentLoaded', function() {
        const alert = document.createElement('div');
        alert.className = 'alert alert-success alert-dismissible fade show position-fixed';
        alert.style.top = '20px';
        alert.style.right = '20px';
        alert.style.zIndex = '9999';
        alert.innerHTML = `
                <i class="fas fa-check-circle me-2"></i>
                <%= request.getAttribute("exito") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            `;
        document.body.appendChild(alert);

        setTimeout(() => {
            alert.remove();
        }, 5000);
    });
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
    document.addEventListener('DOMContentLoaded', function() {
        const alert = document.createElement('div');
        alert.className = 'alert alert-danger alert-dismissible fade show position-fixed';
        alert.style.top = '20px';
        alert.style.right = '20px';
        alert.style.zIndex = '9999';
        alert.innerHTML = `
                <i class="fas fa-exclamation-circle me-2"></i>
                <%= request.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            `;
        document.body.appendChild(alert);

        setTimeout(() => {
            alert.remove();
        }, 5000);
    });
    <% } %>
</script>
</body>
</html>
