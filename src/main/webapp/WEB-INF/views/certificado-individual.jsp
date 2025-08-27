<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Certificado de Vacunación - ${nino.nombres} ${nino.apellidos}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .certificado-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .progress-circle {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            font-weight: bold;
            color: white;
            margin: 0 auto;
        }
        .vacuna-aplicada {
            background-color: #28a745;
        }
        .vacuna-pendiente {
            background-color: #ffc107;
            color: #212529;
        }
        .vacuna-vencida {
            background-color: #dc3545;
        }
        @media print {
            .no-print { display: none !important; }
            .card { border: 1px solid #000 !important; }
        }
    </style>
</head>
<body class="bg-light">
<div class="no-print">
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/certificados">
                <i class="fas fa-certificate me-2"></i>Certificados de Vacunación
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="${pageContext.request.contextPath}/certificados">
                    <i class="fas fa-arrow-left me-1"></i>Volver a Certificados
                </a>
                <a class="nav-link" href="${pageContext.request.contextPath}/dashboard-padre">
                    <i class="fas fa-home me-1"></i>Dashboard
                </a>
            </div>
        </div>
    </nav>
</div>

<div class="container mt-4">
    <!-- Encabezado del Certificado -->
    <div class="card shadow mb-4">
        <div class="certificado-header">
            <div class="row align-items-center">
                <div class="col-md-3">
                    <i class="fas fa-shield-alt fa-4x"></i>
                </div>
                <div class="col-md-6">
                    <h2 class="mb-0">CERTIFICADO DE VACUNACIÓN</h2>
                    <p class="mb-0">Sistema Nacional de Inmunizaciones</p>
                    <small>Ministerio de Salud Pública del Ecuador</small>
                </div>
                <div class="col-md-3">
                    <div class="progress-circle ${porcentajeVacunacion >= 80 ? 'vacuna-aplicada' : porcentajeVacunacion >= 50 ? 'vacuna-pendiente' : 'vacuna-vencida'}">
                        ${porcentajeVacunacion}%
                    </div>
                    <small class="d-block mt-2">Cobertura</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Información del Niño -->
    <div class="card shadow mb-4">
        <div class="card-header bg-info text-white">
            <h5 class="mb-0"><i class="fas fa-child me-2"></i>Información del Menor</h5>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <table class="table table-borderless">
                        <tr>
                            <td><strong>Nombres:</strong></td>
                            <td>${nino.nombres}</td>
                        </tr>
                        <tr>
                            <td><strong>Apellidos:</strong></td>
                            <td>${nino.apellidos}</td>
                        </tr>
                        <tr>
                            <td><strong>Cédula:</strong></td>
                            <td>${nino.cedula}</td>
                        </tr>
                    </table>
                </div>
                <div class="col-md-6">
                    <table class="table table-borderless">
                        <tr>
                            <td><strong>Fecha de Nacimiento:</strong></td>
                            <td><fmt:formatDate value="${nino.fechaNacimiento}" pattern="dd/MM/yyyy"/></td>
                        </tr>
                        <tr>
                            <td><strong>Edad:</strong></td>
                            <td>${nino.edad} meses</td>
                        </tr>
                        <tr>
                            <td><strong>Género:</strong></td>
                            <td>${nino.genero}</td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Historial de Vacunación -->
    <div class="card shadow mb-4">
        <div class="card-header bg-success text-white">
            <h5 class="mb-0"><i class="fas fa-syringe me-2"></i>Historial de Vacunación</h5>
        </div>
        <div class="card-body">
            <c:choose>
                <c:when test="${not empty historialCompleto}">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                            <thead class="table-dark">
                            <tr>
                                <th>Vacuna</th>
                                <th>Enfermedad</th>
                                <th>Dosis</th>
                                <th>Fecha Aplicación</th>
                                <th>Lote</th>
                                <th>Aplicada por</th>
                                <th>Estado</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="vacuna" items="${historialCompleto}">
                                <tr>
                                    <td><strong>${vacuna.nombreVacuna}</strong></td>
                                    <td>${vacuna.enfermedad}</td>
                                    <td>
                                        <span class="badge bg-primary">${vacuna.dosis}° Dosis</span>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${vacuna.fechaAplicacion}" pattern="dd/MM/yyyy"/>
                                    </td>
                                    <td>
                                        <code>${vacuna.lote}</code>
                                    </td>
                                    <td>${vacuna.medicoNombre}</td>
                                    <td>
                                                <span class="badge bg-success">
                                                    <i class="fas fa-check-circle me-1"></i>Aplicada
                                                </span>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="text-center py-4">
                        <i class="fas fa-info-circle fa-3x text-muted mb-3"></i>
                        <h5 class="text-muted">No hay vacunas registradas</h5>
                        <p class="text-muted">Este niño aún no tiene vacunas aplicadas en el sistema.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Información Legal -->
    <div class="card shadow mb-4">
        <div class="card-header bg-warning text-dark">
            <h6 class="mb-0"><i class="fas fa-exclamation-triangle me-2"></i>Información Legal</h6>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <h6>Validez del Certificado:</h6>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-check text-success me-2"></i>Válido para trámites educativos</li>
                        <li><i class="fas fa-check text-success me-2"></i>Válido para viajes nacionales</li>
                        <li><i class="fas fa-info text-info me-2"></i>Para viajes internacionales consulte requisitos específicos</li>
                    </ul>
                </div>
                <div class="col-md-6">
                    <h6>Información de Contacto:</h6>
                    <p class="mb-1"><strong>Centro de Salud:</strong> Centro Histórico</p>
                    <p class="mb-1"><strong>Teléfono:</strong> (02) 2-951-000</p>
                    <p class="mb-1"><strong>Email:</strong> vacunacion@msp.gob.ec</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Pie del Certificado -->
    <div class="card shadow mb-4">
        <div class="card-body text-center">
            <p class="mb-2">
                <strong>Certificado generado el:</strong>
                <fmt:formatDate value="<%=new java.util.Date()%>" pattern="dd/MM/yyyy 'a las' HH:mm"/>
            </p>
            <p class="text-muted mb-0">
                Este certificado es válido únicamente con el sello y firma del centro de salud emisor.
                Para verificar la autenticidad, contacte al Ministerio de Salud Pública.
            </p>
        </div>
    </div>

    <!-- Botones de Acción -->
    <div class="no-print mb-4">
        <div class="d-grid gap-2 d-md-flex justify-content-md-center">
            <button type="button" class="btn btn-primary btn-lg" onclick="window.print()">
                <i class="fas fa-print me-2"></i>Imprimir Certificado
            </button>
            <button type="button" class="btn btn-success btn-lg" onclick="descargarPDF()">
                <i class="fas fa-file-pdf me-2"></i>Descargar PDF
            </button>
            <button type="button" class="btn btn-info btn-lg" onclick="enviarEmail()">
                <i class="fas fa-envelope me-2"></i>Enviar por Email
            </button>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function descargarPDF() {
        // En una implementación real, esto generaría un PDF del certificado
        alert('Funcionalidad de descarga PDF en desarrollo. Use la opción de imprimir y seleccione "Guardar como PDF".');
    }

    function enviarEmail() {
        const email = prompt('Ingrese el email donde desea recibir el certificado:');
        if (email && email.includes('@')) {
            // En una implementación real, esto enviaría el certificado por email
            alert('Certificado enviado a: ' + email + '\n\nEsta funcionalidad está en desarrollo.');
        } else if (email) {
            alert('Por favor ingrese un email válido.');
        }
    }

    // Configurar impresión
    window.addEventListener('beforeprint', function() {
        document.title = 'Certificado_Vacunacion_${nino.nombres}_${nino.apellidos}';
    });
</script>
</body>
</html>
