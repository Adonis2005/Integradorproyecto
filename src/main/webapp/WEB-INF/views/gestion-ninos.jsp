<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Nino" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Niños - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
                    <i class="fas fa-user-circle fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>
                        <%= (Integer) session.getAttribute("rol") == 1 ? "Padre/Representante" :
                                (Integer) session.getAttribute("rol") == 2 ? "Médico/Enfermería" : "Administrador" %>
                    </small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="<%= (Integer) session.getAttribute("rol") == 1 ? "dashboard-padre" : "dashboard-medico" %>">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i><%= (Integer) session.getAttribute("rol") == 1 ? "Mis Hijos" : "Gestión de Niños" %>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="historial-vacunacion">
                            <i class="fas fa-syringe me-2"></i>Historial de Vacunas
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
                    <i class="fas fa-child me-2"></i>Gestión de Niños
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalRegistroNino">
                        <i class="fas fa-plus me-2"></i>Registrar Niño
                    </button>
                </div>
            </div>

            <!-- Mensajes -->
            <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle me-2"></i>
                <%= request.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <% if (request.getAttribute("exito") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle me-2"></i>
                <%= request.getAttribute("exito") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <!-- Tabla de niños -->
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">
                        <i class="fas fa-list me-2"></i>Lista de Niños Registrados
                    </h5>
                </div>
                <div class="card-body">
                    <%
                        List<Nino> ninos = (List<Nino>) request.getAttribute("ninos");
                        if (ninos != null && !ninos.isEmpty()) {
                    %>

                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                            <thead class="table-dark">
                            <tr>
                                <th>Nombre Completo</th>
                                <th>Cédula</th>
                                <th>Fecha Nacimiento</th>
                                <th>Género</th>
                                <th>Edad</th>
                                <th>Acciones</th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (Nino nino : ninos) { %>
                            <tr>
                                <td>
                                    <i class="fas fa-<%= "M".equals(nino.getGenero()) ? "mars text-primary" : "venus text-danger" %> me-2"></i>
                                    <%= nino.getNombre() %> <%= nino.getApellido() %>
                                </td>
                                <td><%= nino.getCedula() %></td>
                                <td><%= nino.getFechaNacimiento() %></td>
                                <td>
                                            <span class="badge bg-<%= "M".equals(nino.getGenero()) ? "primary" : "danger" %>">
                                                <%= "M".equals(nino.getGenero()) ? "Masculino" : "Femenino" %>
                                            </span>
                                </td>
                                <td>
                                    <%
                                        java.time.LocalDate nacimiento = nino.getFechaNacimiento().toLocalDate();
                                        java.time.LocalDate ahora = java.time.LocalDate.now();
                                        java.time.Period periodo = java.time.Period.between(nacimiento, ahora);
                                    %>
                                    <%= periodo.getYears() %> años, <%= periodo.getMonths() %> meses
                                </td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <a href="historial-vacunacion?id=<%= nino.getIdNino() %>"
                                           class="btn btn-outline-info btn-sm" title="Ver Historial">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                        <button type="button" class="btn btn-outline-warning btn-sm"
                                                onclick="editarNino(<%= nino.getIdNino() %>, '<%= nino.getNombre() %>', '<%= nino.getApellido() %>', '<%= nino.getCedula() %>', '<%= nino.getFechaNacimiento() %>', '<%= nino.getGenero() %>')"
                                                title="Editar">
                                            <i class="fas fa-edit"></i>
                                        </button>
                                        <% if ((Integer) session.getAttribute("rol") != 1) { %>
                                        <button type="button" class="btn btn-outline-danger btn-sm"
                                                onclick="confirmarEliminar(<%= nino.getIdNino() %>, '<%= nino.getNombre() %> <%= nino.getApellido() %>')"
                                                title="Eliminar">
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
                        <i class="fas fa-child fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">No hay niños registrados</h4>
                        <p class="text-muted">Registra el primer niño para comenzar a llevar el control de vacunación.</p>
                    </div>

                    <% } %>
                </div>
            </div>
        </main>
    </div>
</div>

<!-- Modal Registro/Edición de Niño -->
<div class="modal fade" id="modalRegistroNino" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="tituloModal">
                    <i class="fas fa-plus me-2"></i>Registrar Niño
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="gestion-ninos" id="formNino">
                <div class="modal-body">
                    <input type="hidden" name="accion" id="accion" value="registrar">
                    <input type="hidden" name="idNino" id="idNino">

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="nombre" class="form-label">
                                <i class="fas fa-user me-2"></i>Nombre
                            </label>
                            <input type="text" class="form-control" id="nombre" name="nombre"
                                   value="<%= request.getAttribute("nombre") != null ? request.getAttribute("nombre") : "" %>"
                                   required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="apellido" class="form-label">
                                <i class="fas fa-user me-2"></i>Apellido
                            </label>
                            <input type="text" class="form-control" id="apellido" name="apellido"
                                   value="<%= request.getAttribute("apellido") != null ? request.getAttribute("apellido") : "" %>"
                                   required>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="cedula" class="form-label">
                                <i class="fas fa-id-card me-2"></i>Cédula
                            </label>
                            <input type="text" class="form-control" id="cedula" name="cedula"
                                   value="<%= request.getAttribute("cedula") != null ? request.getAttribute("cedula") : "" %>"
                                   maxlength="10" required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="fechaNacimiento" class="form-label">
                                <i class="fas fa-birthday-cake me-2"></i>Fecha de Nacimiento
                            </label>
                            <input type="date" class="form-control" id="fechaNacimiento" name="fechaNacimiento"
                                   value="<%= request.getAttribute("fechaNacimiento") != null ? request.getAttribute("fechaNacimiento") : "" %>"
                                   required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="genero" class="form-label">
                            <i class="fas fa-venus-mars me-2"></i>Género
                        </label>
                        <select class="form-select" id="genero" name="genero" required>
                            <option value="">Seleccione el género</option>
                            <option value="M" <%= "M".equals(request.getAttribute("genero")) ? "selected" : "" %>>
                                Masculino
                            </option>
                            <option value="F" <%= "F".equals(request.getAttribute("genero")) ? "selected" : "" %>>
                                Femenino
                            </option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="fas fa-times me-2"></i>Cancelar
                    </button>
                    <button type="submit" class="btn btn-primary" id="btnGuardar">
                        <i class="fas fa-save me-2"></i>Guardar
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal Confirmación Eliminar -->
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
                <p>¿Está seguro que desea eliminar al niño <strong id="nombreEliminar"></strong>?</p>
                <p class="text-danger">
                    <i class="fas fa-warning me-2"></i>
                    Esta acción no se puede deshacer y se eliminará todo el historial de vacunación.
                </p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-2"></i>Cancelar
                </button>
                <form method="post" action="gestion-ninos" style="display: inline;">
                    <input type="hidden" name="accion" value="eliminar">
                    <input type="hidden" name="idNino" id="idEliminar">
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
    // Función para editar niño
    function editarNino(id, nombre, apellido, cedula, fechaNacimiento, genero) {
        document.getElementById('tituloModal').innerHTML = '<i class="fas fa-edit me-2"></i>Editar Niño';
        document.getElementById('accion').value = 'actualizar';
        document.getElementById('idNino').value = id;
        document.getElementById('nombre').value = nombre;
        document.getElementById('apellido').value = apellido;
        document.getElementById('cedula').value = cedula;
        document.getElementById('fechaNacimiento').value = fechaNacimiento;
        document.getElementById('genero').value = genero;
        document.getElementById('btnGuardar').innerHTML = '<i class="fas fa-save me-2"></i>Actualizar';

        new bootstrap.Modal(document.getElementById('modalRegistroNino')).show();
    }

    // Función para confirmar eliminación
    function confirmarEliminar(id, nombre) {
        document.getElementById('nombreEliminar').textContent = nombre;
        document.getElementById('idEliminar').value = id;
        new bootstrap.Modal(document.getElementById('modalEliminar')).show();
    }

    // Limpiar modal al cerrarlo
    document.getElementById('modalRegistroNino').addEventListener('hidden.bs.modal', function () {
        document.getElementById('formNino').reset();
        document.getElementById('tituloModal').innerHTML = '<i class="fas fa-plus me-2"></i>Registrar Niño';
        document.getElementById('accion').value = 'registrar';
        document.getElementById('idNino').value = '';
        document.getElementById('btnGuardar').innerHTML = '<i class="fas fa-save me-2"></i>Guardar';
    });

    // Validación de cédula ecuatoriana
    document.getElementById('cedula').addEventListener('input', function() {
        const cedula = this.value;
        if (cedula.length === 10) {
            if (!validarCedulaEcuatoriana(cedula)) {
                this.setCustomValidity('Cédula ecuatoriana no válida');
            } else {
                this.setCustomValidity('');
            }
        }
    });

    function validarCedulaEcuatoriana(cedula) {
        if (cedula.length !== 10) return false;

        const digitos = cedula.split('').map(Number);
        const provincia = parseInt(cedula.substring(0, 2));

        if (provincia < 1 || provincia > 24) return false;

        const coeficientes = [2, 1, 2, 1, 2, 1, 2, 1, 2];
        let suma = 0;

        for (let i = 0; i < 9; i++) {
            let resultado = digitos[i] * coeficientes[i];
            if (resultado > 9) resultado -= 9;
            suma += resultado;
        }

        const digitoVerificador = suma % 10 === 0 ? 0 : 10 - (suma % 10);
        return digitoVerificador === digitos[9];
    }

    // Mostrar modal si hay errores
    <% if (request.getAttribute("error") != null) { %>
    new bootstrap.Modal(document.getElementById('modalRegistroNino')).show();
    <% } %>
</script>
</body>
</html>
