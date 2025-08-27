<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventario de Vacunas - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.11.5/css/dataTables.bootstrap5.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard-${sessionScope.rol == 2 ? 'medico' : 'admin'}">
            <i class="fas fa-boxes me-2"></i>Inventario de Vacunas
        </a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="${pageContext.request.contextPath}/dashboard-${sessionScope.rol == 2 ? 'medico' : 'admin'}">
                <i class="fas fa-arrow-left me-1"></i>Volver al Dashboard
            </a>
        </div>
    </div>
</nav>

<div class="container-fluid mt-4">
    <!-- Estadísticas Rápidas -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card bg-success text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h4 id="totalDisponibles">0</h4>
                            <p class="mb-0">Disponibles</p>
                        </div>
                        <i class="fas fa-check-circle fa-2x"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card bg-warning text-dark">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h4 id="totalProximasVencer">0</h4>
                            <p class="mb-0">Próximas a Vencer</p>
                        </div>
                        <i class="fas fa-exclamation-triangle fa-2x"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card bg-info text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h4 id="totalReservadas">0</h4>
                            <p class="mb-0">Reservadas</p>
                        </div>
                        <i class="fas fa-clock fa-2x"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card bg-danger text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h4 id="totalVencidas">0</h4>
                            <p class="mb-0">Vencidas</p>
                        </div>
                        <i class="fas fa-times-circle fa-2x"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Tabla de Inventario -->
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0">
                <i class="fas fa-list me-2"></i>Inventario Detallado de Vacunas
            </h5>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table id="tablaInventario" class="table table-striped table-hover">
                    <thead class="table-dark">
                    <tr>
                        <th>Vacuna</th>
                        <th>Enfermedad</th>
                        <th>Disponibles</th>
                        <th>Reservadas</th>
                        <th>Próximas a Vencer</th>
                        <th>Vencidas</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="vacuna" items="${vacunas}">
                        <c:set var="stock" value="${inventario[vacuna.idVacuna]}" />
                        <tr>
                            <td><strong>${vacuna.nombre}</strong></td>
                            <td>${vacuna.enfermedad}</td>
                            <td>
                                <span class="badge bg-success fs-6">${stock.disponibles}</span>
                            </td>
                            <td>
                                <span class="badge bg-info fs-6">${stock.reservadas}</span>
                            </td>
                            <td>
                                <span class="badge bg-warning fs-6">${stock.proximasVencer}</span>
                            </td>
                            <td>
                                <span class="badge bg-danger fs-6">${stock.vencidas}</span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${stock.disponibles > 20}">
                                        <span class="badge bg-success">Stock Normal</span>
                                    </c:when>
                                    <c:when test="${stock.disponibles > 5}">
                                        <span class="badge bg-warning">Stock Bajo</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger">Stock Crítico</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <button class="btn btn-sm btn-primary" onclick="actualizarStock(${vacuna.idVacuna})">
                                    <i class="fas fa-edit"></i>
                                </button>
                                <button class="btn btn-sm btn-info" onclick="verDetalles(${vacuna.idVacuna})">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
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
        // Inicializar DataTable
        $('#tablaInventario').DataTable({
            language: {
                url: 'https://cdn.datatables.net/plug-ins/1.11.5/i18n/es-ES.json'
            },
            order: [[6, 'asc']] // Ordenar por estado
        });

        // Calcular totales
        calcularTotales();
    });

    function calcularTotales() {
        let totalDisponibles = 0;
        let totalReservadas = 0;
        let totalProximasVencer = 0;
        let totalVencidas = 0;

        $('#tablaInventario tbody tr').each(function() {
            const disponibles = parseInt($(this).find('td:eq(2) .badge').text()) || 0;
            const reservadas = parseInt($(this).find('td:eq(3) .badge').text()) || 0;
            const proximasVencer = parseInt($(this).find('td:eq(4) .badge').text()) || 0;
            const vencidas = parseInt($(this).find('td:eq(5) .badge').text()) || 0;

            totalDisponibles += disponibles;
            totalReservadas += reservadas;
            totalProximasVencer += proximasVencer;
            totalVencidas += vencidas;
        });

        $('#totalDisponibles').text(totalDisponibles);
        $('#totalReservadas').text(totalReservadas);
        $('#totalProximasVencer').text(totalProximasVencer);
        $('#totalVencidas').text(totalVencidas);
    }

    function actualizarStock(idVacuna) {
        // En implementación real, abriría modal para actualizar stock
        alert('Funcionalidad de actualización de stock en desarrollo.\nID Vacuna: ' + idVacuna);
    }

    function verDetalles(idVacuna) {
        // En implementación real, mostraría detalles del inventario
        alert('Funcionalidad de detalles de inventario en desarrollo.\nID Vacuna: ' + idVacuna);
    }
</script>
</body>
</html>
