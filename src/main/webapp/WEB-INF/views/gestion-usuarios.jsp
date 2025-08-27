<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Usuario" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Usuarios - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #dc3545 0%, #fd7e14 100%);
        }
        .table-actions {
            white-space: nowrap;
        }
        .badge-rol {
            font-size: 0.8rem;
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
                    <i class="fas fa-user-shield fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Administrador</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="../dashboard-admin">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="usuarios">
                            <i class="fas fa-users me-2"></i>Gestión de Usuarios
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="../reportes">
                            <i class="fas fa-chart-bar me-2"></i>Reportes
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="../auditoria">
                            <i class="fas fa-clipboard-list me-2"></i>Auditoría
                        </a>
                    </li>
                    <li class="nav-item mt-3">
                        <a class="nav-link text-white" href="../logout">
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
                    <i class="fas fa-users me-2"></i>Gestión de Usuarios
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <a href="usuarios?accion=nuevo" class="btn btn-success">
                            <i class="fas fa-plus me-2"></i>Nuevo Usuario
                        </a>
                    </div>
                </div>
            </div>

            Mensajes
            <% if (request.getParameter("exito") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle me-2"></i>
                <%= request.getParameter("exito") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle me-2"></i>
                <%= request.getParameter("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            Tabla de usuarios
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">
                        <i class="fas fa-list me-2"></i>Lista de Usuarios
                    </h5>
                </div>
                <div class="card-body">
                    <%
                        List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
                        if (usuarios != null && !usuarios.isEmpty()) {
                    %>

                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Nombre Completo</th>
                                <th>Cédula</th>
                                <th>Correo</th>
                                <th>Rol</th>
                                <th>Estado</th>
                                <th>Fecha Registro</th>
                                <th class="table-actions">Acciones</th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (Usuario usuario : usuarios) { %>
                            <tr>
                                <td><%= usuario.getIdUsuario() %></td>
                                <td>
                                    <strong><%= usuario.getNombre() %> <%= usuario.getApellido() %></strong>
                                </td>
                                <td><%= usuario.getCedula() %></td>
                                <td><%= usuario.getCorreo() %></td>
                                <td>
                                    <%
                                        String rolClass = "";
                                        String rolTexto = "";
                                        switch(usuario.getIdRol()) {
                                            case 1:
                                                rolClass = "bg-primary";
                                                rolTexto = "Padre";
                                                break;
                                            case 2:
                                                rolClass = "bg-success";
                                                rolTexto = "Médico";
                                                break;
                                            case 3:
                                                rolClass = "bg-danger";
                                                rolTexto = "Admin";
                                                break;
                                            default:
                                                rolClass = "bg-secondary";
                                                rolTexto = "Desconocido";
                                        }
                                    %>
                                    <span class="badge <%= rolClass %> badge-rol">
                                                <%= rolTexto %>
                                            </span>
                                </td>
                                <td>
                                    <% if (usuario.isActivo()) { %>
                                    <span class="badge bg-success">Activo</span>
                                    <% } else { %>
                                    <span class="badge bg-secondary">Inactivo</span>
                                    <% } %>
                                </td>
                                <td>
                                    <% if (usuario.getFechaRegistro() != null) { %>
                                    <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(usuario.getFechaRegistro()) %>
                                    <% } else { %>
                                    -
                                    <% } %>
                                </td>
                                <td class="table-actions">
                                    <div class="btn-group" role="group">
                                        <a href="usuarios?accion=editar&id=<%= usuario.getIdUsuario() %>"
                                           class="btn btn-outline-primary btn-sm" title="Editar">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <%
                                            Integer idUsuarioActual = (Integer) session.getAttribute("idUsuario");
                                            if (usuario.getIdUsuario() != idUsuarioActual) {
                                        %>
                                        <button type="button" class="btn btn-outline-danger btn-sm"
                                                title="Eliminar" onclick="confirmarEliminacion(<%= usuario.getIdUsuario() %>, '<%= usuario.getNombre() %> <%= usuario.getApellido() %>')">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                        <% } %>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </div>

                    <% } else { %>

                    <div class="text-center py-5">
                        <i class="fas fa-users fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">No hay usuarios registrados</h4>
                        <p class="text-muted">Crea el primer usuario para comenzar.</p>
                        <a href="usuarios?accion=nuevo" class="btn btn-success">
                            <i class="fas fa-plus me-2"></i>Crear Primer Usuario
                        </a>
                    </div>

                    <% } %>
                </div>
            </div>
        </main>
    </div>
</div>

Modal de confirmación de eliminación
<div class="modal fade" id="modalEliminar" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title">
                    <i class="fas fa-exclamation-triangle me-2"></i>Confirmar Eliminación
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>¿Está seguro que desea eliminar al usuario <strong id="nombreUsuario"></strong>?</p>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    Esta acción no se puede deshacer.
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-2"></i>Cancelar
                </button>
                <form method="post" style="display: inline;">
                    <input type="hidden" name="accion" value="eliminar">
                    <input type="hidden" name="id" id="idUsuarioEliminar">
                    <button type="submit" class="btn btn-danger">
                        <i class="fas fa-trash me-2"></i>Eliminar
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function confirmarEliminacion(id, nombre) {
        document.getElementById('idUsuarioEliminar').value = id;
        document.getElementById('nombreUsuario').textContent = nombre;
        new bootstrap.Modal(document.getElementById('modalEliminar')).show();
    }
</script>
</body>
</html>
