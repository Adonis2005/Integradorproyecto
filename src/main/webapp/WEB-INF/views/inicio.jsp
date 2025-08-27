<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Vacunación Infantil</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            color: white;
        }
        .logo-container {
            text-align: center;
            margin-bottom: 3rem;
        }
        .logo {
            font-size: 4rem;
            margin-bottom: 1rem;
        }
        .btn-custom {
            margin: 0.5rem;
            padding: 15px 30px;
            font-size: 1.1rem;
            border-radius: 50px;
            transition: all 0.3s;
        }
        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .info-section {
            padding: 5rem 0;
            background: #f8f9fa;
        }
        .feature-card {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            margin: 1rem 0;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .feature-card:hover {
            transform: translateY(-5px);
        }
        .feature-icon {
            font-size: 3rem;
            color: #667eea;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
Hero Section
<section class="hero-section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8 text-center">
                <div class="logo-container">
                    <div class="logo">
                        <i class="fas fa-syringe"></i>
                    </div>
                    <h1 class="display-4 fw-bold mb-4">¡BIENVENIDO!</h1>
                    <h2 class="h3 mb-4">Sistema de Vacunación Infantil</h2>
                    <p class="lead mb-5">
                        Lleva un registro digital completo de las vacunas de tus hijos y
                        mantente informado sobre el esquema de vacunación.
                    </p>
                </div>

                <div class="d-flex flex-wrap justify-content-center">
                    <a href="login" class="btn btn-light btn-custom">
                        <i class="fas fa-sign-in-alt me-2"></i>Iniciar Sesión
                    </a>
                    <a href="registro" class="btn btn-outline-light btn-custom">
                        <i class="fas fa-user-plus me-2"></i>Registrar
                    </a>
                    <a href="#conocer-mas" class="btn btn-info btn-custom">
                        <i class="fas fa-info-circle me-2"></i>Conocer Más
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>

Información Section
<section id="conocer-mas" class="info-section">
    <div class="container">
        <div class="row">
            <div class="col-12 text-center mb-5">
                <h2 class="display-5 fw-bold text-primary">Información sobre Vacunas</h2>
                <p class="lead text-muted">
                    Conoce la importancia de la vacunación y mantén protegida la salud de tu familia
                </p>
            </div>
        </div>

        <div class="row">
            Para Padres de Familia
            <div class="col-lg-6">
                <div class="feature-card">
                    <div class="text-center">
                        <i class="fas fa-users feature-icon"></i>
                        <h3 class="h4 fw-bold text-primary">Para Padres de Familia</h3>
                    </div>

                    <h5 class="text-primary mt-4">¿Por qué son importantes las vacunas?</h5>
                    <p>
                        Las vacunas protegen a los niños de enfermedades graves y potencialmente mortales.
                        Son una de las herramientas más efectivas de la medicina preventiva.
                    </p>

                    <h5 class="text-primary mt-3">Enfermedades Inmunoprevenibles</h5>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-check text-success me-2"></i>Sarampión, Rubéola y Paperas (SRP)</li>
                        <li><i class="fas fa-check text-success me-2"></i>Poliomielitis</li>
                        <li><i class="fas fa-check text-success me-2"></i>Hepatitis B</li>
                        <li><i class="fas fa-check text-success me-2"></i>Tuberculosis (BCG)</li>
                        <li><i class="fas fa-check text-success me-2"></i>Rotavirus</li>
                        <li><i class="fas fa-check text-success me-2"></i>Neumococo</li>
                        <li><i class="fas fa-check text-success me-2"></i>Pentavalente (DPT+HB+Hib)</li>
                        <li><i class="fas fa-check text-success me-2"></i>Influenza</li>
                        <li><i class="fas fa-check text-success me-2"></i>Varicela</li>
                        <li><i class="fas fa-check text-success me-2"></i>Fiebre Amarilla</li>
                    </ul>

                    <h5 class="text-primary mt-3">¿Dónde puedo aplicar las vacunas a mi hijo?</h5>
                    <p>
                        En los Centros de Salud del Ministerio de Salud Pública del Ecuador.
                        Las vacunas del esquema regular son <strong>gratuitas</strong> y están disponibles
                        en todos los centros de salud del país.
                    </p>

                    <div class="alert alert-info">
                        <i class="fas fa-info-circle me-2"></i>
                        <strong>Recuerda:</strong> Mantén siempre actualizado el carnet de vacunas
                        de tu hijo y respeta las fechas programadas.
                    </div>
                </div>
            </div>

            Para Profesionales de Enfermería
            <div class="col-lg-6">
                <div class="feature-card">
                    <div class="text-center">
                        <i class="fas fa-user-md feature-icon"></i>
                        <h3 class="h4 fw-bold text-success">Para Profesionales de Enfermería</h3>
                    </div>

                    <h5 class="text-success mt-4">Esquema Nacional de Vacunación</h5>
                    <p>
                        El Ecuador cuenta con un esquema de vacunación que protege contra
                        las principales enfermedades inmunoprevenibles desde el nacimiento.
                    </p>

                    <h5 class="text-success mt-3">Calendario de Vacunación</h5>
                    <div class="table-responsive">
                        <table class="table table-sm table-striped">
                            <thead class="table-success">
                            <tr>
                                <th>Edad</th>
                                <th>Vacuna</th>
                                <th>Dosis</th>
                            </tr>
                            </thead>
                            <tbody>
                            <tr>
                                <td>Recién nacido</td>
                                <td>BCG, HB</td>
                                <td>Única, 1ra</td>
                            </tr>
                            <tr>
                                <td>2 meses</td>
                                <td>Pentavalente, fIPV, Rotavirus, Neumococo</td>
                                <td>1ra dosis</td>
                            </tr>
                            <tr>
                                <td>4 meses</td>
                                <td>Pentavalente, fIPV, Rotavirus, Neumococo</td>
                                <td>2da dosis</td>
                            </tr>
                            <tr>
                                <td>6 meses</td>
                                <td>Pentavalente, bOPV, Neumococo</td>
                                <td>3ra dosis</td>
                            </tr>
                            <tr>
                                <td>12 meses</td>
                                <td>SRP, Varicela</td>
                                <td>1ra dosis</td>
                            </tr>
                            <tr>
                                <td>18 meses</td>
                                <td>DPT, bOPV, SRP</td>
                                <td>Refuerzo</td>
                            </tr>
                            </tbody>
                        </table>
                    </div>

                    <h5 class="text-success mt-3">Consideraciones Técnicas</h5>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-check text-success me-2"></i>Verificar contraindicaciones antes de aplicar</li>
                        <li><i class="fas fa-check text-success me-2"></i>Mantener cadena de frío</li>
                        <li><i class="fas fa-check text-success me-2"></i>Registrar en el sistema nacional</li>
                        <li><i class="fas fa-check text-success me-2"></i>Educar a los padres sobre reacciones esperadas</li>
                        <li><i class="fas fa-check text-success me-2"></i>Programar próximas citas</li>
                    </ul>

                    <div class="alert alert-success">
                        <i class="fas fa-stethoscope me-2"></i>
                        <strong>Importante:</strong> Cada vacuna aplicada debe ser registrada
                        inmediatamente en el sistema para mantener actualizado el esquema del niño.
                    </div>
                </div>
            </div>
        </div>

        Centros de Salud del Centro Histórico
        <div class="row mt-5">
            <div class="col-12">
                <div class="feature-card">
                    <div class="text-center mb-4">
                        <i class="fas fa-map-marker-alt feature-icon"></i>
                        <h3 class="h4 fw-bold text-warning">Centros de Salud - Centro Histórico de Quito</h3>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <h5 class="text-warning">Centros de Salud Disponibles:</h5>
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item">
                                    <i class="fas fa-hospital me-2 text-primary"></i>
                                    <strong>Centro de Salud San Roque</strong><br>
                                    <small class="text-muted">Calle Rocafuerte y Cuenca</small>
                                </li>
                                <li class="list-group-item">
                                    <i class="fas fa-hospital me-2 text-primary"></i>
                                    <strong>Centro de Salud La Merced</strong><br>
                                    <small class="text-muted">Calle Chile y Cuenca</small>
                                </li>
                                <li class="list-group-item">
                                    <i class="fas fa-hospital me-2 text-primary"></i>
                                    <strong>Centro de Salud San Marcos</strong><br>
                                    <small class="text-muted">Calle Junín y Olmedo</small>
                                </li>
                                <li class="list-group-item">
                                    <i class="fas fa-hospital me-2 text-primary"></i>
                                    <strong>Centro de Salud González Suárez</strong><br>
                                    <small class="text-muted">Av. González Suárez y Calama</small>
                                </li>
                            </ul>
                        </div>
                        <div class="col-md-6">
                            <h5 class="text-warning">Horarios de Atención:</h5>
                            <div class="alert alert-warning">
                                <i class="fas fa-clock me-2"></i>
                                <strong>Lunes a Viernes:</strong> 7:00 AM - 4:00 PM<br>
                                <strong>Sábados:</strong> 8:00 AM - 12:00 PM<br>
                                <strong>Domingos:</strong> Cerrado
                            </div>

                            <h6 class="text-warning">Servicios Disponibles:</h6>
                            <ul class="list-unstyled">
                                <li><i class="fas fa-syringe text-success me-2"></i>Vacunación infantil</li>
                                <li><i class="fas fa-baby text-success me-2"></i>Control de niño sano</li>
                                <li><i class="fas fa-heartbeat text-success me-2"></i>Consulta pediátrica</li>
                                <li><i class="fas fa-clipboard-list text-success me-2"></i>Certificados de vacunación</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

Footer
<footer class="bg-dark text-white py-4">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h5><i class="fas fa-syringe me-2"></i>Sistema de Vacunación Infantil</h5>
                <p class="mb-0">Protegiendo la salud de nuestros niños</p>
            </div>
            <div class="col-md-6 text-md-end">
                <p class="mb-0">
                    <i class="fas fa-phone me-2"></i>Línea de información: 171
                </p>
                <p class="mb-0">
                    <i class="fas fa-envelope me-2"></i>info@msp.gob.ec
                </p>
            </div>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Smooth scrolling para el botón "Conocer Más"
    document.querySelector('a[href="#conocer-mas"]').addEventListener('click', function(e) {
        e.preventDefault();
        document.querySelector('#conocer-mas').scrollIntoView({
            behavior: 'smooth'
        });
    });
</script>
</body>
</html>
