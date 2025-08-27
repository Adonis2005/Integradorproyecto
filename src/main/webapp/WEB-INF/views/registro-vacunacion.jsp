<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro de Vacunación - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard-medico">
            <i class="fas fa-syringe me-2"></i>Sistema de Vacunación
        </a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="${pageContext.request.contextPath}/dashboard-medico">
                <i class="fas fa-arrow-left me-1"></i>Volver al Dashboard
            </a>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout">
                <i class="fas fa-sign-out-alt me-1"></i>Cerrar Sesión
            </a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row">
        <div class="col-md-8 mx-auto">
            <div class="card shadow">
                <div class="card-header bg-success text-white">
                    <h4 class="mb-0">
                        <i class="fas fa-plus-circle me-2"></i>Registrar Nueva Vacunación
                    </h4>
                </div>
                <div class="card-body">
                    <!-- Mensajes de error y éxito -->
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-triangle me-2"></i>${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <c:if test="${not empty exito}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="fas fa-check-circle me-2"></i>${exito}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/registro-vacunacion" id="formRegistroVacunacion">
                        <input type="hidden" name="accion" value="registrar">

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="idNino" class="form-label">
                                    <i class="fas fa-child me-1"></i>Seleccionar Niño *
                                </label>
                                <select class="form-select select2" id="idNino" name="idNino" required>
                                    <option value="">-- Seleccione un niño --</option>
                                    <c:forEach var="nino" items="${ninos}">
                                        <option value="${nino.idNino}"
                                            ${param.idNino == nino.idNino ? 'selected' : ''}
                                                data-cedula="${nino.cedula}"
                                                data-edad="${nino.edad}">
                                                ${nino.nombres} ${nino.apellidos} - ${nino.cedula}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="idVacuna" class="form-label">
                                    <i class="fas fa-syringe me-1"></i>Seleccionar Vacuna *
                                </label>
                                <select class="form-select select2" id="idVacuna" name="idVacuna" required>
                                    <option value="">-- Seleccione una vacuna --</option>
                                    <c:forEach var="vacuna" items="${vacunas}">
                                        <option value="${vacuna.idVacuna}"
                                            ${param.idVacuna == vacuna.idVacuna ? 'selected' : ''}
                                                data-edad-minima="${vacuna.edadMinima}"
                                                data-edad-maxima="${vacuna.edadMaxima}">
                                                ${vacuna.nombre} - ${vacuna.enfermedad}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="fechaAplicacion" class="form-label">
                                    <i class="fas fa-calendar me-1"></i>Fecha de Aplicación *
                                </label>
                                <input type="date" class="form-control" id="fechaAplicacion"
                                       name="fechaAplicacion" value="${param.fechaAplicacion}"
                                       max="<fmt:formatDate value='<%=new java.util.Date()%>' pattern='yyyy-MM-dd'/>" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="lote" class="form-label">
                                    <i class="fas fa-barcode me-1"></i>Lote de la Vacuna *
                                </label>
                                <input type="text" class="form-control" id="lote" name="lote"
                                       value="${param.lote}" placeholder="Ej: LOT2024001" required>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="dosis" class="form-label">
                                    <i class="fas fa-hashtag me-1"></i>Número de Dosis *
                                </label>
                                <select class="form-select" id="dosis" name="dosis" required>
                                    <option value="">-- Seleccione --</option>
                                    <option value="1" ${param.dosis == '1' ? 'selected' : ''}>Primera Dosis</option>
                                    <option value="2" ${param.dosis == '2' ? 'selected' : ''}>Segunda Dosis</option>
                                    <option value="3" ${param.dosis == '3' ? 'selected' : ''}>Tercera Dosis</option>
                                    <option value="4" ${param.dosis == '4' ? 'selected' : ''}>Cuarta Dosis</option>
                                    <option value="5" ${param.dosis == '5' ? 'selected' : ''}>Quinta Dosis</option>
                                </select>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="fas fa-info-circle me-1"></i>Información del Niño
                                </label>
                                <div class="card bg-light">
                                    <div class="card-body p-2">
                                        <div id="infoNino" class="text-muted">
                                            Seleccione un niño para ver su información
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="observaciones" class="form-label">
                                <i class="fas fa-notes-medical me-1"></i>Observaciones
                            </label>
                            <textarea class="form-control" id="observaciones" name="observaciones"
                                      rows="3" placeholder="Observaciones adicionales sobre la aplicación...">${param.observaciones}</textarea>
                        </div>

                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>
                            <strong>Importante:</strong> Verifique que la edad del niño sea apropiada para la vacuna seleccionada.
                            Asegúrese de que el lote de la vacuna no esté vencido.
                        </div>

                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <button type="button" class="btn btn-secondary me-md-2" onclick="limpiarFormulario()">
                                <i class="fas fa-eraser me-1"></i>Limpiar
                            </button>
                            <button type="submit" class="btn btn-success">
                                <i class="fas fa-save me-1"></i>Registrar Vacunación
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

<script>
    $(document).ready(function() {
        // Inicializar Select2
        $('.select2').select2({
            theme: 'bootstrap-5',
            placeholder: function() {
                return $(this).data('placeholder');
            }
        });

        // Mostrar información del niño seleccionado
        $('#idNino').change(function() {
            const selectedOption = $(this).find('option:selected');
            if (selectedOption.val()) {
                const cedula = selectedOption.data('cedula');
                const edad = selectedOption.data('edad');
                const nombre = selectedOption.text().split(' - ')[0];

                $('#infoNino').html(`
                        <strong>${nombre}</strong><br>
                        <small>Cédula: ${cedula} | Edad: ${edad} meses</small>
                    `);

                // Validar vacunas disponibles para la edad
                validarVacunasPorEdad(edad);
            } else {
                $('#infoNino').text('Seleccione un niño para ver su información');
            }
        });

        // Validar vacunas por edad del niño
        function validarVacunasPorEdad(edadNino) {
            $('#idVacuna option').each(function() {
                const option = $(this);
                if (option.val()) {
                    const edadMinima = parseInt(option.data('edad-minima')) || 0;
                    const edadMaxima = parseInt(option.data('edad-maxima')) || 999;

                    if (edadNino < edadMinima || edadNino > edadMaxima) {
                        option.prop('disabled', true).addClass('text-muted');
                    } else {
                        option.prop('disabled', false).removeClass('text-muted');
                    }
                }
            });
            $('#idVacuna').trigger('change.select2');
        }

        // Establecer fecha actual por defecto
        const today = new Date().toISOString().split('T')[0];
        if (!$('#fechaAplicacion').val()) {
            $('#fechaAplicacion').val(today);
        }
    });

    function limpiarFormulario() {
        $('#formRegistroVacunacion')[0].reset();
        $('.select2').val(null).trigger('change');
        $('#infoNino').text('Seleccione un niño para ver su información');
    }

    // Validación antes de enviar
    $('#formRegistroVacunacion').submit(function(e) {
        const ninoSeleccionado = $('#idNino').val();
        const vacunaSeleccionada = $('#idVacuna').val();

        if (!ninoSeleccionado || !vacunaSeleccionada) {
            e.preventDefault();
            alert('Por favor, seleccione tanto el niño como la vacuna.');
            return false;
        }

        // Validar que la vacuna no esté deshabilitada
        const vacunaOption = $('#idVacuna option:selected');
        if (vacunaOption.prop('disabled')) {
            e.preventDefault();
            alert('La vacuna seleccionada no es apropiada para la edad del niño.');
            return false;
        }

        return confirm('¿Está seguro de registrar esta vacunación?');
    });
</script>
</body>
</html>
