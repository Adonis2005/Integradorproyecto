<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= request.getAttribute("accion") != null ? "Editar" : "Nuevo" %> Usuario - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #dc3545 0%, #fd7e14 100%);
        }
        .form-section {
            background: #f8f9fa;
            padding: 15px;
            margin: 20px 0;
            border-left: 4px solid #dc3545;
            border-radius: 5px;
        }
        .form-section h5 {
            color: #dc3545;
            font-weight: bold;
            margin-bottom: 15px;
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
                    <i class="fas fa-user-<%= request.getAttribute("accion") != null ? "edit" : "plus" %> me-2"></i>
                    <%= request.getAttribute("accion") != null ? "Editar" : "Nuevo" %> Usuario
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <a href="usuarios" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Volver
                        </a>
                    </div>
                </div>
            </div>

            Mensajes de error
            <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger" role="alert">
                <i class="fas fa-exclamation-triangle me-2"></i>
                <%= request.getAttribute("error") %>
            </div>
            <% } %>

            Formulario
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">
                        <i class="fas fa-user me-2"></i>
                        <%= request.getAttribute("accion") != null ? "Registro del Profesional de Enfermería" : "Datos del Usuario" %>
                    </h5>
                </div>
                <div class="card-body">
                    <%
                        Usuario usuario = (Usuario) request.getAttribute("usuario");
                        boolean esEdicion = usuario != null;
                    %>

                    <form method="post" action="usuarios">
                        <input type="hidden" name="accion" value="<%= esEdicion ? "actualizar" : "crear" %>">
                        <% if (esEdicion) { %>
                        <input type="hidden" name="id" value="<%= usuario.getIdUsuario() %>">
                        <% } %>

                        Datos Personales
                        <div class="form-section">
                            <h5><i class="fas fa-user me-2"></i>Datos Personales</h5>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="nombre" class="form-label">
                                        <i class="fas fa-user me-2"></i>Nombres
                                    </label>
                                    <input type="text" class="form-control" id="nombre" name="nombre"
                                           value="<%= esEdicion ? usuario.getNombre() : (request.getAttribute("nombre") != null ? request.getAttribute("nombre") : "") %>"
                                           placeholder="Ingrese los nombres" required>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="apellido" class="form-label">
                                        <i class="fas fa-user me-2"></i>Apellidos
                                    </label>
                                    <input type="text" class="form-control" id="apellido" name="apellido"
                                           value="<%= esEdicion ? usuario.getApellido() : (request.getAttribute("apellido") != null ? request.getAttribute("apellido") : "") %>"
                                           placeholder="Ingrese los apellidos" required>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="cedula" class="form-label">
                                        <i class="fas fa-id-card me-2"></i>Cédula
                                    </label>
                                    <input type="text" class="form-control" id="cedula" name="cedula"
                                           value="<%= esEdicion ? usuario.getCedula() : (request.getAttribute("cedula") != null ? request.getAttribute("cedula") : "") %>"
                                           placeholder="1234567890" maxlength="10" required>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="correo" class="form-label">
                                        <i class="fas fa-envelope me-2"></i>Correo Electrónico
                                    </label>
                                    <input type="email" class="form-control" id="correo" name="correo"
                                           value="<%= esEdicion ? usuario.getCorreo() : (request.getAttribute("correo") != null ? request.getAttribute("correo") : "") %>"
                                           placeholder="ejemplo@correo.com" required>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="telefono" class="form-label">
                                        <i class="fas fa-phone me-2"></i>Teléfono
                                    </label>
                                    <input type="tel" class="form-control" id="telefono" name="telefono"
                                           value="<%= esEdicion ? (usuario.getTelefono() != null ? usuario.getTelefono() : "") : (request.getAttribute("telefono") != null ? request.getAttribute("telefono") : "") %>"
                                           placeholder="0987654321" maxlength="10">
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="direccion" class="form-label">
                                        <i class="fas fa-map-marker-alt me-2"></i>Dirección
                                    </label>
                                    <input type="text" class="form-control" id="direccion" name="direccion"
                                           value="<%= esEdicion ? (usuario.getDireccion() != null ? usuario.getDireccion() : "") : (request.getAttribute("direccion") != null ? request.getAttribute("direccion") : "") %>"
                                           placeholder="Dirección de domicilio">
                                </div>
                            </div>
                        </div>

                        Datos del Sistema
                        <div class="form-section">
                            <h5><i class="fas fa-cog me-2"></i>Datos del Sistema</h5>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="rol" class="form-label">
                                        <i class="fas fa-user-tag me-2"></i>Rol del Usuario
                                    </label>
                                    <select class="form-select" id="rol" name="rol" required>
                                        <option value="">Seleccione un rol</option>
                                        <option value="1" <%= (esEdicion && usuario.getIdRol() == 1) || "1".equals(request.getAttribute("rol")) ? "selected" : "" %>>
                                            Padre/Representante
                                        </option>
                                        <option value="2" <%= (esEdicion && usuario.getIdRol() == 2) || "2".equals(request.getAttribute("rol")) ? "selected" : "" %>>
                                            Médico/Enfermería
                                        </option>
                                        <option value="3" <%= (esEdicion && usuario.getIdRol() == 3) || "3".equals(request.getAttribute("rol")) ? "selected" : "" %>>
                                            Administrador
                                        </option>
                                    </select>
                                </div>

                                <% if (!esEdicion) { %>
                                <div class="col-md-6 mb-3">
                                    <label for="contrasena" class="form-label">
                                        <i class="fas fa-lock me-2"></i>Contraseña
                                    </label>
                                    <input type="password" class="form-control" id="contrasena" name="contrasena"
                                           placeholder="Mínimo 6 caracteres" minlength="6" required>
                                </div>
                                <% } %>
                            </div>

                            <% if (esEdicion) { %>
                            <div class="alert alert-info">
                                <i class="fas fa-info-circle me-2"></i>
                                <strong>Nota:</strong> Para cambiar la contraseña, el usuario debe usar la opción
                                "Cambiar contraseña" desde su perfil.
                            </div>
                            <% } %>
                        </div>

                        Botones
                        <div class="d-flex justify-content-end gap-2">
                            <a href="usuarios" class="btn btn-secondary">
                                <i class="fas fa-times me-2"></i>Cancelar
                            </a>
                            <button type="submit" class="btn btn-success">
                                <i class="fas fa-save me-2"></i>
                                <%= esEdicion ? "Actualizar" : "Crear" %> Usuario
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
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
</script>
</body>
</html>
