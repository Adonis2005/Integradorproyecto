<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 2rem 0;
        }
        .registro-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .registro-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
        }
        .section-title {
            background: #f8f9fa;
            padding: 10px 15px;
            margin: 20px -15px 15px -15px;
            border-left: 4px solid #667eea;
            font-weight: bold;
            color: #495057;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-10 col-lg-8">
            <div class="registro-card">
                <div class="registro-header">
                    <i class="fas fa-user-plus fa-3x mb-3"></i>
                    <h3>Registro del Perfil del Niño</h3>
                    <p class="mb-0">Sistema de Vacunación Infantil</p>
                </div>

                <div class="card-body p-4">
                    <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger" role="alert">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                    <% } %>

                    <form method="post" action="registro" id="registroForm">
                        <div class="section-title">
                            <i class="fas fa-child me-2"></i>Datos del Niño o Niña
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="nombreNino" class="form-label">
                                    <i class="fas fa-user me-2"></i>Nombre del niño o niña
                                </label>
                                <input type="text" class="form-control" id="nombreNino" name="nombreNino"
                                       value="<%= request.getAttribute("nombreNino") != null ? request.getAttribute("nombreNino") : "" %>"
                                       placeholder="Ingrese el nombre" required autocomplete="given-name">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="apellidoNino" class="form-label">
                                    <i class="fas fa-user me-2"></i>Apellidos del niño o niña
                                </label>
                                <input type="text" class="form-control" id="apellidoNino" name="apellidoNino"
                                       value="<%= request.getAttribute("apellidoNino") != null ? request.getAttribute("apellidoNino") : "" %>"
                                       placeholder="Ingrese los apellidos" required autocomplete="family-name">
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="cedulaNino" class="form-label">
                                    <i class="fas fa-id-card me-2"></i>Cédula del niño
                                </label>
                                <input type="text" class="form-control" id="cedulaNino" name="cedulaNino"
                                       value="<%= request.getAttribute("cedulaNino") != null ? request.getAttribute("cedulaNino") : "" %>"
                                       placeholder="1234567890" maxlength="10" required autocomplete="off">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="fechaNacimiento" class="form-label">
                                    <i class="fas fa-calendar me-2"></i>Fecha de nacimiento
                                </label>
                                <input type="date" class="form-control" id="fechaNacimiento" name="fechaNacimiento"
                                       value="<%= request.getAttribute("fechaNacimiento") != null ? request.getAttribute("fechaNacimiento") : "" %>"
                                       required autocomplete="bday">
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="genero" class="form-label">
                                <i class="fas fa-venus-mars me-2"></i>Género
                            </label>
                            <select class="form-select" id="genero" name="genero" required autocomplete="sex">
                                <option value="">Seleccione el género</option>
                                <option value="M" <%= "M".equals(request.getAttribute("genero")) ? "selected" : "" %>>
                                    Masculino
                                </option>
                                <option value="F" <%= "F".equals(request.getAttribute("genero")) ? "selected" : "" %>>
                                    Femenino
                                </option>
                            </select>
                        </div>

                        <div class="section-title">
                            <i class="fas fa-users me-2"></i>Datos del Representante (Madre o Padre de Familia)
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="nombre" class="form-label">
                                    <i class="fas fa-user me-2"></i>Nombres del representante
                                </label>
                                <input type="text" class="form-control" id="nombre" name="nombre"
                                       value="<%= request.getAttribute("nombre") != null ? request.getAttribute("nombre") : "" %>"
                                       placeholder="Ingrese sus nombres" required autocomplete="given-name">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="apellido" class="form-label">
                                    <i class="fas fa-user me-2"></i>Apellidos del representante
                                </label>
                                <input type="text" class="form-control" id="apellido" name="apellido"
                                       value="<%= request.getAttribute("apellido") != null ? request.getAttribute("apellido") : "" %>"
                                       placeholder="Ingrese sus apellidos" required autocomplete="family-name">
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="cedula" class="form-label">
                                    <i class="fas fa-id-card me-2"></i>Cédula del representante
                                </label>
                                <input type="text" class="form-control" id="cedula" name="cedula"
                                       value="<%= request.getAttribute("cedula") != null ? request.getAttribute("cedula") : "" %>"
                                       placeholder="1234567890" maxlength="10" required autocomplete="username">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="correo" class="form-label">
                                    <i class="fas fa-envelope me-2"></i>Correo electrónico
                                </label>
                                <input type="email" class="form-control" id="correo" name="correo"
                                       value="<%= request.getAttribute("correo") != null ? request.getAttribute("correo") : "" %>"
                                       placeholder="ejemplo@correo.com" required autocomplete="email">
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="telefono" class="form-label">
                                    <i class="fas fa-phone me-2"></i>Teléfono
                                </label>
                                <input type="tel" class="form-control" id="telefono" name="telefono"
                                       value="<%= request.getAttribute("telefono") != null ? request.getAttribute("telefono") : "" %>"
                                       placeholder="0987654321" maxlength="10" autocomplete="tel">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="direccion" class="form-label">
                                    <i class="fas fa-map-marker-alt me-2"></i>Dirección
                                </label>
                                <input type="text" class="form-control" id="direccion" name="direccion"
                                       value="<%= request.getAttribute("direccion") != null ? request.getAttribute("direccion") : "" %>"
                                       placeholder="Dirección de domicilio" autocomplete="address-line1">
                            </div>
                        </div>

                        <div class="section-title">
                            <i class="fas fa-key me-2"></i>Datos de Acceso
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="contrasena" class="form-label">
                                    <i class="fas fa-lock me-2"></i>Contraseña
                                </label>
                                <input type="password" class="form-control" id="contrasena" name="contrasena"
                                       placeholder="Mínimo 6 caracteres" minlength="6" required autocomplete="new-password">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="confirmarContrasena" class="form-label">
                                    <i class="fas fa-lock me-2"></i>Confirmar contraseña
                                </label>
                                <input type="password" class="form-control" id="confirmarContrasena" name="confirmarContrasena"
                                       placeholder="Repita la contraseña" required autocomplete="new-password">
                            </div>
                        </div>

                        <div class="d-grid gap-2 mt-4">
                            <button type="submit" class="btn btn-primary btn-lg">
                                <i class="fas fa-user-plus me-2"></i>Usuario Registrado
                            </button>
                        </div>
                    </form>

                    <hr class="my-4">

                    <div class="text-center">
                        <p class="mb-0">¿Ya tienes una cuenta?</p>
                        <a href="login" class="btn btn-outline-primary">
                            <i class="fas fa-sign-in-alt me-2"></i>Iniciar Sesión
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Validación de contraseñas
    document.getElementById('confirmarContrasena').addEventListener('input', function() {
        const contrasena = document.getElementById('contrasena').value;
        const confirmar = this.value;

        if (contrasena !== confirmar) {
            this.setCustomValidity('Las contraseñas no coinciden');
        } else {
            this.setCustomValidity('');
        }
    });

    // Validación de cédula ecuatoriana
    function validarCedula(cedula) {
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

    // Validar cédula del representante
    document.getElementById('cedula').addEventListener('input', function() {
        const cedula = this.value;
        if (cedula.length === 10) {
            if (!validarCedula(cedula)) {
                this.setCustomValidity('Cédula ecuatoriana no válida');
            } else {
                this.setCustomValidity('');
            }
        }
    });

    // Validar cédula del niño
    document.getElementById('cedulaNino').addEventListener('input', function() {
        const cedula = this.value;
        if (cedula.length === 10) {
            if (!validarCedula(cedula)) {
                this.setCustomValidity('Cédula ecuatoriana no válida');
            } else {
                this.setCustomValidity('');
            }
        }
    });

    // Validar fecha de nacimiento (no puede ser futura)
    document.getElementById('fechaNacimiento').addEventListener('change', function() {
        const fechaSeleccionada = new Date(this.value);
        const hoy = new Date();

        if (fechaSeleccionada > hoy) {
            this.setCustomValidity('La fecha de nacimiento no puede ser futura');
        } else {
            this.setCustomValidity('');
        }
    });
</script>
</body>
</html>