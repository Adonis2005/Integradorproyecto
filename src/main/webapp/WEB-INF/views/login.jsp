<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesión - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .login-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .login-header {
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
        .btn-success {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            border: none;
        }
        .btn-success:hover {
            background: linear-gradient(135deg, #218838 0%, #1e7e34 100%);
        }
        .role-selector {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 1.5rem;
            margin: 1rem 0;
        }
        .role-btn {
            width: 100%;
            padding: 15px;
            margin: 5px 0;
            border-radius: 10px;
            transition: all 0.3s;
        }
        .role-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="login-card">
                <div class="login-header">
                    <i class="fas fa-syringe fa-3x mb-3"></i>
                    <h3>Sistema de Vacunación Infantil</h3>
                    <p class="mb-0">Iniciar Sesión</p>
                </div>

                <div class="card-body p-4">
                    <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger" role="alert">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                    <% } %>

                    <% if (request.getAttribute("exito") != null) { %>
                    <div class="alert alert-success" role="alert">
                        <i class="fas fa-check-circle me-2"></i>
                        <%= request.getAttribute("exito") %>
                    </div>
                    <% } %>

                    <div class="role-selector">
                        <h5 class="text-center mb-3">
                            <i class="fas fa-user-tag me-2"></i>Seleccione su perfil
                        </h5>

                        <div class="row">
                            <div class="col-6">
                                <button type="button" class="btn btn-success role-btn" onclick="mostrarFormulario('padre')">
                                    <i class="fas fa-users fa-2x mb-2"></i><br>
                                    <strong>SOY MADRE/PADRE DE FAMILIA</strong>
                                </button>
                            </div>
                            <div class="col-6">
                                <button type="button" class="btn btn-primary role-btn" onclick="mostrarFormulario('medico')">
                                    <i class="fas fa-user-md fa-2x mb-2"></i><br>
                                    <strong>SOY PERSONAL DE SALUD</strong>
                                </button>
                            </div>
                        </div>
                    </div>

                    <div id="loginForm" style="display: none;">
                        <form method="post" action="login">
                            <input type="hidden" id="tipoUsuario" name="tipoUsuario" value="">

                            <div class="mb-3">
                                <label for="cedula" class="form-label">
                                    <i class="fas fa-id-card me-2"></i>Cédula
                                </label>
                                <input type="text" class="form-control" id="cedula" name="cedula"
                                       placeholder="Ingrese su cédula" maxlength="10" required autocomplete="username">
                            </div>

                            <div class="mb-3">
                                <label for="contrasena" class="form-label">
                                    <i class="fas fa-lock me-2"></i>Contraseña
                                </label>
                                <input type="password" class="form-control" id="contrasena" name="contrasena"
                                       placeholder="Ingrese su contraseña" required autocomplete="current-password">
                            </div>

                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-primary btn-lg">
                                    <i class="fas fa-sign-in-alt me-2"></i>Iniciar Sesión
                                </button>
                            </div>
                        </form>

                        <div class="text-center mt-3">
                            <button type="button" class="btn btn-link" onclick="volverSelector()">
                                <i class="fas fa-arrow-left me-2"></i>Volver a selección de perfil
                            </button>
                        </div>
                    </div>

                    <hr class="my-4">

                    <div class="text-center">
                        <p class="mb-2">¿No tienes una cuenta como padre de familia?</p>
                        <a href="registro" class="btn btn-outline-primary">
                            <i class="fas fa-user-plus me-2"></i>Registrarse
                        </a>
                        <br><br>
                        <a href="inicio" class="btn btn-link">
                            <i class="fas fa-home me-2"></i>Volver al inicio
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function mostrarFormulario(tipo) {
        document.getElementById('tipoUsuario').value = tipo;
        document.querySelector('.role-selector').style.display = 'none';
        document.getElementById('loginForm').style.display = 'block';

        const cedulaInput = document.getElementById('cedula');
        if (tipo === 'padre') {
            cedulaInput.placeholder = 'Cédula del representante';
        } else {
            cedulaInput.placeholder = 'Cédula del profesional';
        }
        cedulaInput.focus(); // Enfoca el input de cédula al mostrar el formulario.
    }

    function volverSelector() {
        document.querySelector('.role-selector').style.display = 'block';
        document.getElementById('loginForm').style.display = 'none';
        document.getElementById('tipoUsuario').value = '';
    }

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

    // Se mantiene la función aquí para la demostración, pero se recomienda moverla a un archivo JS externo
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