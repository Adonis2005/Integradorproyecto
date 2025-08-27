<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Nino" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Certificados de Vacunación - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .certificado-card {
            border: 1px solid #ddd;
            border-radius: 15px;
            padding: 20px;
            margin: 15px 0;
            transition: all 0.3s ease;
        }
        .certificado-card:hover {
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            transform: translateY(-2px);
        }
        .progress-circle {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            color: white;
            font-size: 18px;
        }
        .progress-high { background-color: #28a745; }
        .progress-medium { background-color: #ffc107; }
        .progress-low { background-color: #dc3545; }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        Sidebar
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <i class="fas fa-user-circle fa-3x mb-2"></i>
                    <h5>${sessionScope.nombre} ${sessionScope.apellido}</h5>
                    <small>Padre/Representante</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="dashboard-padre">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i>Mis Hijos
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="historial-vacunacion">
                            <i class="fas fa-syringe me-2"></i>Esquema de Vacunación
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="alertas">
                            <i class="fas fa-bell me-2"></i>Alertas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="certificados">
                            <i class="fas fa-certificate me-2"></i>Certificados
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="centros-vacunacion">
                            <i class="fas fa-map-marker-alt me-2"></i>Centros de Vacunación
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

        Main content
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">
                    <i class="fas fa-certificate me-2"></i>Certificados de Vacunación
                </h1>
            </div>

            <div class="alert alert-info">
                <h5><i class="fas fa-info-circle me-2"></i>Información sobre Certificados</h5>
                <p>Los certificados de vacunación son documentos oficiales que comprueban que tu hijo ha recibido las vacunas según el esquema nacional de inmunizaciones. Estos documentos son necesarios para:</p>
                <ul>
                    <li>Inscripción en centros educativos</li>
                    <li>Trámites de viaje al exterior</li>
                    <li>Solicitudes de visa</li>
                    <li>Controles médicos</li>
                </ul>
            </div>

            <div class="row">
                <%
                    List<Nino> ninos = (List<Nino>) request.getAttribute("ninos");
                    if (ninos != null && !ninos.isEmpty()) {
                        for (Nino nino : ninos) {
                            // Simular porcentaje de vacunación
                            int porcentaje = 75 + (nino.getIdNino() % 3) * 10;
                            String progressClass = porcentaje >= 80 ? "progress-high" :
                                    porcentaje >= 50 ? "progress-medium" : "progress-low";
                %>
                <div class="col-lg-6 mb-4">
                    <div class="certificado-card">
                        <div class="row">
                            <div class="col-md-8">
                                <h5 class="text-primary">
                                    <i class="fas fa-<%= "M".equals(nino.getGenero()) ? "mars" : "venus" %> me-2"></i>
                                    <%= nino.getNombre() %> <%= nino.getApellido() %>
                                </h5>
                                <p class="mb-1">
                                    <i class="fas fa-id-card me-2"></i>
                                    Cédula: <%= nino.getCedula() %>
                                </p>
                                <p class="mb-1">
                                    <i class="fas fa-birthday-cake me-2"></i>
                                    Fecha de nacimiento: <%= nino.getFechaNacimiento() %>
                                </p>
                                <p class="mb-3">
                                    <i class="fas fa-calendar me-2"></i>
                                    Edad: <%= nino.getEdadEnMeses() %> meses
                                </p>

                                <div class="mb-3">
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <small class="text-muted">Esquema de vacunación completado</small>
                                        <small class="text-muted"><%= porcentaje %>%</small>
                                    </div>
                                    <div class="progress" style="height: 8px;">
                                        <div class="progress-bar <%= porcentaje >= 80 ? "bg-success" :
                                                                       porcentaje >= 50 ? "bg-warning" : "bg-danger" %>"
                                             role="progressbar" style="width: <%= porcentaje %>%"
                                             aria-valuenow="<%= porcentaje %>" aria-valuemin="0" aria-valuemax="100">
                                        </div>
                                    </div>
                                </div>

                                <div class="d-flex gap-2">
                                    <a href="certificados?id=<%= nino.getIdNino() %>"
                                       class="btn btn-primary btn-sm">
                                        <i class="fas fa-eye me-1"></i>Ver Certificado
                                    </a>
                                    <button class="btn btn-success btn-sm" onclick="descargarPDF(<%= nino.getIdNino() %>)">
                                        <i class="fas fa-download me-1"></i>Descargar PDF
                                    </button>
                                    <button class="btn btn-outline-info btn-sm" onclick="enviarEmail(<%= nino.getIdNino() %>)">
                                        <i class="fas fa-envelope me-1"></i>Enviar por Email
                                    </button>
                                </div>
                            </div>
                            <div class="col-md-4 text-center">
                                <div class="<%= progressClass %> progress-circle mx-auto mb-3">
                                    <%= porcentaje %>%
                                </div>
                                <% if (porcentaje >= 80) { %>
                                <span class="badge bg-success">Esquema Completo</span>
                                <% } else if (porcentaje >= 50) { %>
                                <span class="badge bg-warning">En Progreso</span>
                                <% } else { %>
                                <span class="badge bg-danger">Incompleto</span>
                                <% } %>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                    }
                } else {
                %>
                <div class="col-12">
                    <div class="text-center py-5">
                        <i class="fas fa-child fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">No hay hijos registrados</h4>
                        <p class="text-muted">Registra a tu primer hijo para poder generar certificados de vacunación.</p>
                        <a href="gestion-ninos" class="btn btn-primary">
                            <i class="fas fa-plus me-2"></i>Registrar Hijo
                        </a>
                    </div>
                </div>
                <% } %>
            </div>

            Información adicional
            <div class="row mt-4">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5><i class="fas fa-question-circle me-2"></i>¿Cómo obtener certificados oficiales?</h5>
                        </div>
                        <div class="card-body">
                            <p>Para obtener certificados oficiales con validez legal:</p>
                            <ol>
                                <li>Acude al centro de salud donde se aplicaron las vacunas</li>
                                <li>Presenta la cédula del niño y del representante</li>
                                <li>Solicita el certificado oficial de vacunación</li>
                                <li>El documento debe tener sello y firma del médico</li>
                            </ol>
                            <div class="alert alert-warning mt-3">
                                <small><i class="fas fa-exclamation-triangle me-2"></i>
                                    Los certificados generados en este sistema son para referencia personal.
                                    Para trámites oficiales, solicita el documento en el centro de salud.</small>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5><i class="fas fa-shield-alt me-2"></i>Validez Internacional</h5>
                        </div>
                        <div class="card-body">
                            <p>Para viajes internacionales, algunos países requieren:</p>
                            <ul>
                                <li><strong>Certificado Internacional de Vacunación:</strong> Documento amarillo de la OMS</li>
                                <li><strong>Vacuna contra Fiebre Amarilla:</strong> Obligatoria para ciertos destinos</li>
                                <li><strong>Traducción oficial:</strong> En algunos casos</li>
                                <li><strong>Apostilla:</strong> Para validez en países del Convenio de La Haya</li>
                            </ul>
                            <div class="text-center mt-3">
                                <a href="centros-vacunacion" class="btn btn-outline-primary">
                                    <i class="fas fa-map-marker-alt me-2"></i>Centros Autorizados
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function descargarPDF(idNino) {
        // Simular descarga de PDF
        alert('Generando certificado PDF para el niño ID: ' + idNino + '\n\nEsta funcionalidad estará disponible próximamente.');

        // En una implementación real, esto haría una petición al servidor
        // window.open('certificados/pdf?id=' + idNino, '_blank');
    }

    function enviarEmail(idNino) {
        const email = prompt('Ingresa el email donde deseas recibir el certificado:');
        if (email) {
            alert('Certificado enviado a: ' + email + '\n\nEsta funcionalidad estará disponible próximamente.');

            // En una implementación real, esto haría una petición AJAX
            // fetch('certificados/email', { method: 'POST', body: JSON.stringify({idNino, email}) })
        }
    }
</script>
</body>
</html>
