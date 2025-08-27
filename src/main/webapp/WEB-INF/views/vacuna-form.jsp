<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Vacuna" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= request.getAttribute("accion") != null ? "Editar" : "Nueva" %> Vacuna - Sistema de Vacunación</title>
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
                    <i class="fas fa-syringe me-2"></i>
                    <%= request.getAttribute("accion") != null ? "Editar" : "Nueva" %> Vacuna
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <a href="admin/vacunas" class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Volver
                    </a>
                </div>
            </div>

            <!-- Mensajes de error -->
            <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i><%= request.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <!-- Formulario -->
            <div class="row justify-content-center">
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-<%= request.getAttribute("accion") != null ? "edit" : "plus" %> me-2"></i>
                                Información de la Vacuna
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
                                Vacuna vacuna = (Vacuna) request.getAttribute("vacuna");
                                boolean esEdicion = vacuna != null;
                            %>

                            <form method="post" novalidate>
                                <input type="hidden" name="accion" value="<%= esEdicion ? "actualizar" : "crear" %>">
                                <% if (esEdicion) { %>
                                <input type="hidden" name="id" value="<%= vacuna.getIdVacuna() %>">
                                <% } %>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="nombre" class="form-label">
                                            <i class="fas fa-syringe me-2"></i>Nombre de la Vacuna *
                                        </label>
                                        <input type="text" class="form-control" id="nombre" name="nombre"
                                               value="<%= esEdicion ? vacuna.getNombre() : (request.getAttribute("nombre") != null ? request.getAttribute("nombre") : "") %>"
                                               required>
                                        <div class="invalid-feedback">
                                            Por favor ingrese el nombre de la vacuna.
                                        </div>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label for="edadAplicacion" class="form-label">
                                            <i class="fas fa-calendar me-2"></i>Edad de Aplicación *
                                        </label>
                                        <input type="text" class="form-control" id="edadAplicacion" name="edadAplicacion"
                                               value="<%= esEdicion ? vacuna.getEdadAplicacion() : (request.getAttribute("edadAplicacion") != null ? request.getAttribute("edadAplicacion") : "") %>"
                                               placeholder="Ej: 2 meses, 6 meses, 1 año" required>
                                        <div class="invalid-feedback">
                                            Por favor ingrese la edad de aplicación.
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="descripcion" class="form-label">
                                        <i class="fas fa-info-circle me-2"></i>Descripción *
                                    </label>
                                    <textarea class="form-control" id="descripcion" name="descripcion" rows="3" required><%= esEdicion ? vacuna.getDescripcion() : (request.getAttribute("descripcion") != null ? request.getAttribute("descripcion") : "") %></textarea>
                                    <div class="invalid-feedback">
                                        Por favor ingrese la descripción de la vacuna.
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label for="dosis" class="form-label">
                                            <i class="fas fa-prescription-bottle me-2"></i>Dosis
                                        </label>
                                        <input type="text" class="form-control" id="dosis" name="dosis"
                                               value="<%= esEdicion && vacuna.getDosis() != null ? vacuna.getDosis() : (request.getAttribute("dosis") != null ? request.getAttribute("dosis") : "") %>"
                                               placeholder="Ej: 0.5ml">
                                    </div>

                                    <div class="col-md-4 mb-3">
                                        <label for="laboratorio" class="form-label">
                                            <i class="fas fa-industry me-2"></i>Laboratorio
                                        </label>
                                        <input type="text" class="form-control" id="laboratorio" name="laboratorio"
                                               value="<%= esEdicion && vacuna.getLaboratorio() != null ? vacuna.getLaboratorio() : (request.getAttribute("laboratorio") != null ? request.getAttribute("laboratorio") : "") %>"
                                               placeholder="Nombre del laboratorio">
                                    </div>

                                    <div class="col-md-4 mb-3">
                                        <label for="lote" class="form-label">
                                            <i class="fas fa-barcode me-2"></i>Lote
                                        </label>
                                        <input type="text" class="form-control" id="lote" name="lote"
                                               value="<%= esEdicion && vacuna.getLote() != null ? vacuna.getLote() : (request.getAttribute("lote") != null ? request.getAttribute("lote") : "") %>"
                                               placeholder="Número de lote">
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <label for="fechaVencimiento" class="form-label">
                                        <i class="fas fa-calendar-times me-2"></i>Fecha de Vencimiento
                                    </label>
                                    <input type="date" class="form-control" id="fechaVencimiento" name="fechaVencimiento"
                                           value="<%= esEdicion && vacuna.getFechaVencimiento() != null ? vacuna.getFechaVencimiento().toString() : (request.getAttribute("fechaVencimiento") != null ? request.getAttribute("fechaVencimiento") : "") %>">
                                </div>

                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                    <a href="admin/vacunas" class="btn btn-secondary me-md-2">
                                        <i class="fas fa-times me-2"></i>Cancelar
                                    </a>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-save me-2"></i>
                                        <%= esEdicion ? "Actualizar" : "Crear" %> Vacuna
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Validación del formulario
    (function() {
        'use strict';
        window.addEventListener('load', function() {
            var forms = document.getElementsByClassName('needs-validation');
            var validation = Array.prototype.filter.call(forms, function(form) {
                form.addEventListener('submit', function(event) {
                    if (form.checkValidity() === false) {
                        event.preventDefault();
                        event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                }, false);
            });
        }, false);
    })();
</script>
</body>
</html>
