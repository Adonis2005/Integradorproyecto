<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Nino" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Seleccionar Niño - Historial de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
        }
        .nino-card {
            border-left: 4px solid #17a2b8;
            transition: all 0.3s;
            cursor: pointer;
        }
        .nino-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(23, 162, 184, 0.3);
            border-left-color: #138496;
        }
        .search-box {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 2rem;
            margin-bottom: 2rem;
        }
        .edad-badge {
            font-size: 0.8rem;
            padding: 0.3rem 0.6rem;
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
                    <i class="fas fa-child fa-3x mb-2"></i>
                    <h5><%= session.getAttribute("nombreCompleto") %></h5>
                    <small>Seleccionar Niño</small>
                </div>

                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="<%= (Integer) session.getAttribute("rol") == 1 ? "dashboard-padre" : (Integer) session.getAttribute("rol") == 2 ? "dashboard-medico" : "dashboard-admin" %>">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="historial-vacunacion">
                            <i class="fas fa-history me-2"></i>Historial Vacunas
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="gestion-ninos">
                            <i class="fas fa-child me-2"></i>Gestión de Niños
                        </a>
                    </li>
                    <% if ((Integer) session.getAttribute("rol") == 2) { %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="registro-vacunacion">
                            <i class="fas fa-syringe me-2"></i>Registrar Vacuna
                        </a>
                    </li>
                    <% } %>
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
                    <i class="fas fa-child me-2"></i>Seleccionar Niño para Ver Historial
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <a href="gestion-ninos" class="btn btn-outline-primary">
                            <i class="fas fa-plus me-2"></i>Registrar Nuevo Niño
                        </a>
                    </div>
                </div>
            </div>

            <!-- Buscador -->
            <div class="search-box">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-search"></i>
                                </span>
                            <input type="text" class="form-control" id="buscarNino"
                                   placeholder="Buscar por nombre, apellido o cédula...">
                        </div>
                    </div>
                    <div class="col-md-4">
                        <select class="form-select" id="filtroGenero">
                            <option value="">Todos los géneros</option>
                            <option value="M">Masculino</option>
                            <option value="F">Femenino</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Lista de niños -->
            <div class="row" id="listaNinos">
                <%
                    List<Nino> ninos = (List<Nino>) request.getAttribute("ninos");
                    if (ninos != null && !ninos.isEmpty()) {
                        for (Nino nino : ninos) {
                            // Calcular edad aproximada
                            java.time.LocalDate fechaNac = nino.getFechaNacimiento().toLocalDate();
                            java.time.LocalDate hoy = java.time.LocalDate.now();
                            int anos = java.time.Period.between(fechaNac, hoy).getYears();
                            int meses = java.time.Period.between(fechaNac, hoy).getMonths();
                %>
                <div class="col-md-6 col-lg-4 mb-4 nino-item"
                     data-nombre="<%= nino.getNombre().toLowerCase() %>"
                     data-apellido="<%= nino.getApellido().toLowerCase() %>"
                     data-cedula="<%= nino.getCedula() %>"
                     data-genero="<%= nino.getGenero() %>">
                    <div class="card nino-card h-100" onclick="verHistorial(<%= nino.getIdNino() %>)">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start mb-3">
                                <div class="flex-grow-1">
                                    <h5 class="card-title mb-1">
                                        <i class="fas fa-<%= "M".equals(nino.getGenero()) ? "mars text-primary" : "venus text-danger" %> me-2"></i>
                                        <%= nino.getNombre() %> <%= nino.getApellido() %>
                                    </h5>
                                    <p class="text-muted mb-2">
                                        <i class="fas fa-id-card me-2"></i>
                                        <%= nino.getCedula() %>
                                    </p>
                                </div>
                                <span class="badge bg-<%= "M".equals(nino.getGenero()) ? "primary" : "danger" %> edad-badge">
                                        <%= anos %> años, <%= meses %> meses
                                    </span>
                            </div>

                            <div class="row text-center">
                                <div class="col-6">
                                    <i class="fas fa-birthday-cake text-info mb-1"></i>
                                    <br>
                                    <small class="text-muted">Nacimiento</small>
                                    <br>
                                    <small><%= nino.getFechaNacimiento() %></small>
                                </div>
                                <div class="col-6">
                                    <i class="fas fa-venus-mars text-secondary mb-1"></i>
                                    <br>
                                    <small class="text-muted">Género</small>
                                    <br>
                                    <small><%= "M".equals(nino.getGenero()) ? "Masculino" : "Femenino" %></small>
                                </div>
                            </div>

                            <div class="text-center mt-3">
                                <button class="btn btn-outline-info btn-sm w-100">
                                    <i class="fas fa-history me-2"></i>
                                    Ver Historial de Vacunación
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <% }
                } else { %>
                <div class="col-12">
                    <div class="text-center py-5">
                        <i class="fas fa-child fa-4x text-muted mb-4"></i>
                        <h4 class="text-muted">No hay niños registrados</h4>
                        <p class="text-muted mb-4">
                            <% if ((Integer) session.getAttribute("rol") == 1) { %>
                            Aún no tienes niños registrados en el sistema.
                            <% } else { %>
                            No hay niños registrados en el sistema.
                            <% } %>
                        </p>
                        <a href="gestion-ninos" class="btn btn-primary">
                            <i class="fas fa-plus me-2"></i>Registrar Primer Niño
                        </a>
                    </div>
                </div>
                <% } %>
            </div>

            <!-- Mensaje cuando no hay resultados de búsqueda -->
            <div id="sinResultados" class="text-center py-5" style="display: none;">
                <i class="fas fa-search fa-3x text-muted mb-3"></i>
                <h5 class="text-muted">No se encontraron resultados</h5>
                <p class="text-muted">Intenta con otros términos de búsqueda.</p>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function verHistorial(idNino) {
        window.location.href = `historial-vacunacion?id=${idNino}`;
    }

    // Funcionalidad de búsqueda y filtrado
    document.addEventListener('DOMContentLoaded', function() {
        const buscarInput = document.getElementById('buscarNino');
        const filtroGenero = document.getElementById('filtroGenero');
        const ninosItems = document.querySelectorAll('.nino-item');
        const sinResultados = document.getElementById('sinResultados');

        function filtrarNinos() {
            const textoBusqueda = buscarInput.value.toLowerCase();
            const generoSeleccionado = filtroGenero.value;
            let resultadosVisibles = 0;

            ninosItems.forEach(item => {
                const nombre = item.dataset.nombre;
                const apellido = item.dataset.apellido;
                const cedula = item.dataset.cedula;
                const genero = item.dataset.genero;

                const coincideTexto = textoBusqueda === '' ||
                    nombre.includes(textoBusqueda) ||
                    apellido.includes(textoBusqueda) ||
                    cedula.includes(textoBusqueda);

                const coincideGenero = generoSeleccionado === '' || genero === generoSeleccionado;

                if (coincideTexto && coincideGenero) {
                    item.style.display = 'block';
                    resultadosVisibles++;
                } else {
                    item.style.display = 'none';
                }
            });

            // Mostrar mensaje si no hay resultados
            if (resultadosVisibles === 0 && ninosItems.length > 0) {
                sinResultados.style.display = 'block';
            } else {
                sinResultados.style.display = 'none';
            }
        }

        buscarInput.addEventListener('input', filtrarNinos);
        filtroGenero.addEventListener('change', filtrarNinos);
    });

    // Animación de hover para las tarjetas
    document.querySelectorAll('.nino-card').forEach(card => {
        card.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-5px)';
        });

        card.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0)';
        });
    });
</script>
</body>
</html>
