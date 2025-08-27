<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Vacuna" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Vacunas - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.11.5/css/dataTables.bootstrap5.min.css" rel="stylesheet">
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
                        <a class="nav-link active" href="admin/vacunas">
                            <i class="fas fa-syringe me-2"></i>Gestión de Vacunas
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
                    <i class="fas fa-syringe me-2"></i>Gestión de Vacunas
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <a href="admin/vacunas?accion=nueva" class="btn btn-primary">
                        <i class="fas fa-plus me-2"></i>Nueva Vacuna
                    </a>
                </div>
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

            <!-- Tabla de vacunas -->
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">
                        <i class="fas fa-list me-2"></i>Lista de Vacunas
                    </h5>
                </div>
                <div class="card-body">
                    <%
                        List<Vacuna> vacunas = (List<Vacuna>) request.getAttribute("vacunas");
                        if (vacunas != null && !vacunas.isEmpty()) {
                    %>
                    <div class="table-responsive">
                        <table id="tablaVacunas" class="table table-striped table-hover">
                            <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Descripción</th>
                                <th>Edad Aplicación</th>
                                <th>Dosis</th>
                                <th>Laboratorio</th>
                                <th>Lote</th>
                                <th>Vencimiento</th>
                                <th>Acciones</th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (Vacuna vacuna : vacunas) { %>
                            <tr>
                                <td><%= vacuna.getIdVacuna() %></td>
                                <td><strong><%= vacuna.getNombre() %></strong></td>
                                <td><%= vacuna.getDescripcion() %></td>
                                <td>
                                    <span class="badge bg-info"><%= vacuna.getEdadAplicacion() %></span>
                                </td>
                                <td><%= vacuna.getDosis() != null ? vacuna.getDosis() : "N/A" %></td>
                                <td><%= vacuna.getLaboratorio() != null ? vacuna.getLaboratorio() : "N/A" %></td>
                                <td><%= vacuna.getLote() != null ? vacuna.getLote() : "N/A" %></td>
                                <td>
                                    <% if (vacuna.getFechaVencimiento() != null) { %>
                                    <%= vacuna.getFechaVencimiento().toString() %>
                                    <% } else { %>
                                    N/A
                                    <% } %>
                                </td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <a href="admin/vacunas?accion=editar&id=<%= vacuna.getIdVacuna() %>"
                                           class="btn btn-sm btn-outline-primary" title="Editar">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <button type="button" class="btn btn-sm btn-outline-danger"
                                                onclick="confirmarEliminacion(<%= vacuna.getIdVacuna() %>, '<%= vacuna.getNombre() %>')"
                                                title="Eliminar">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </div>
                    <% } else { %>
                    <div class="text-center py-4">
                        <i class="fas fa-syringe fa-3x text-muted mb-3"></i>
                        <h5 class="text-muted">No hay vacunas registradas</h5>
                        <p class="text-muted">Comience agregando una nueva vacuna al sistema.</p>
                        <a href="admin/vacunas?accion=nueva" class="btn btn-primary">
                            <i class="fas fa-plus me-2"></i>Agregar Primera Vacuna
                        </a>
                    </div>
                    <% } %>
                </div>
            </div>
        </main>
    </div>
</div>

<!-- Modal de confirmación -->
<div class="modal fade" id="modalConfirmacion" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirmar Eliminación</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>¿Está seguro que desea eliminar la vacuna <strong id="nombreVacuna"></strong>?</p>
                <p class="text-danger"><small>Esta acción no se puede deshacer.</small></p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <form id="formEliminar" method="post" style="display: inline;">
                    <input type="hidden" name="accion" value="eliminar">
                    <input type="hidden" name="id" id="idVacunaEliminar">
                    <button type="submit" class="btn btn-danger">Eliminar</button>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.11.5/js/dataTables.bootstrap5.min.js"></script>

<script>
    $(document).ready(function() {
        $('#tablaVacunas').DataTable({
            language: {
                url: 'https://cdn.datatables.net/plug-ins/1.11.5/i18n/es-ES.json'
            },
            pageLength: 10,
            order: [[0, 'desc']]
        });
    });

    function confirmarEliminacion(id, nombre) {
        document.getElementById('idVacunaEliminar').value = id;
        document.getElementById('nombreVacuna').textContent = nombre;
        new bootstrap.Modal(document.getElementById('modalConfirmacion')).show();
    }
</script>
</body>
</html>
