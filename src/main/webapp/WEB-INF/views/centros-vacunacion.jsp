<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Centros de Vacunación - Sistema de Vacunación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        #map {
            height: 500px;
            width: 100%;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .centro-card {
            border: 1px solid #ddd;
            border-radius: 15px;
            padding: 20px;
            margin: 15px 0;
            transition: all 0.3s ease;
            cursor: pointer;
        }
        .centro-card:hover {
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            transform: translateY(-2px);
        }
        .centro-card.selected {
            border-color: #007bff;
            background-color: #f8f9ff;
        }
        .info-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 25px;
            margin: 20px 0;
        }
        .servicio-badge {
            background-color: rgba(255,255,255,0.2);
            color: white;
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.8em;
            margin: 2px;
            display: inline-block;
        }
        .map-controls {
            position: absolute;
            top: 10px;
            right: 10px;
            z-index: 1000;
        }
        .legend {
            background: white;
            padding: 15px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-top: 15px;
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
                    <i class="fas fa-user-circle fa-3x mb-2"></i>
                    <h5>${sessionScope.nombre} ${sessionScope.apellido}</h5>
                    <small>
                        <% if (session.getAttribute("rol").equals(1)) { %>
                        Padre/Representante
                        <% } else if (session.getAttribute("rol").equals(2)) { %>
                        Personal de Salud
                        <% } else { %>
                        Administrador
                        <% } %>
                    </small>
                </div>

                <ul class="nav flex-column">
                    <% if (session.getAttribute("rol").equals(1)) { %>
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
                    <% } else if (session.getAttribute("rol").equals(2)) { %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="dashboard-medico">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="registro-vacunacion">
                            <i class="fas fa-syringe me-2"></i>Registrar Vacunación
                        </a>
                    </li>
                    <% } else { %>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="dashboard-admin">
                            <i class="fas fa-home me-2"></i>Dashboard
                        </a>
                    </li>
                    <% } %>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="centros-vacunacion">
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
                    <i class="fas fa-map-marker-alt me-2"></i>Centros de Vacunación - Centro Histórico de Quito
                </h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <div class="btn-group me-2">
                        <button type="button" class="btn btn-outline-primary" onclick="mostrarTodosCentros()">
                            <i class="fas fa-eye me-2"></i>Ver Todos
                        </button>
                        <button type="button" class="btn btn-outline-success" onclick="centrarMapa()">
                            <i class="fas fa-crosshairs me-2"></i>Centrar Mapa
                        </button>
                    </div>
                </div>
            </div>

            Información general
            <%
                Map<String, Object> infoAdicional = (Map<String, Object>) request.getAttribute("infoAdicional");
            %>
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card text-white bg-primary">
                        <div class="card-body text-center">
                            <h4><%= infoAdicional.get("totalCentros") %></h4>
                            <p class="card-text">Centros Disponibles</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-success">
                        <div class="card-body text-center">
                            <h4>11</h4>
                            <p class="card-text">Vacunas Disponibles</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-info">
                        <div class="card-body text-center">
                            <h4>45K</h4>
                            <p class="card-text">Población Atendida</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-white bg-warning">
                        <div class="card-body text-center">
                            <h4>24/7</h4>
                            <p class="card-text">Emergencias</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                Mapa
                <div class="col-lg-8">
                    <div class="card">
                        <div class="card-header">
                            <h5><i class="fas fa-map me-2"></i>Ubicaciones en el Mapa</h5>
                        </div>
                        <div class="card-body">
                            <div id="map"></div>
                            <div class="legend">
                                <h6><i class="fas fa-info-circle me-2"></i>Leyenda</h6>
                                <div class="row">
                                    <div class="col-md-6">
                                        <i class="fas fa-map-marker-alt text-primary me-2"></i>Centro de Salud Tipo A<br>
                                        <i class="fas fa-map-marker-alt text-success me-2"></i>Centro de Salud Tipo B<br>
                                    </div>
                                    <div class="col-md-6">
                                        <i class="fas fa-map-marker-alt text-danger me-2"></i>Hospital<br>
                                        <i class="fas fa-crosshairs text-muted me-2"></i>Tu ubicación
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                Lista de centros
                <div class="col-lg-4">
                    <div class="card">
                        <div class="card-header">
                            <h5><i class="fas fa-list me-2"></i>Centros Disponibles</h5>
                        </div>
                        <div class="card-body" style="max-height: 600px; overflow-y: auto;">
                            <%
                                List<Map<String, Object>> centrosSalud =
                                        (List<Map<String, Object>>) request.getAttribute("centrosSalud");

                                if (centrosSalud != null) {
                                    for (Map<String, Object> centro : centrosSalud) {
                                        List<String> servicios = (List<String>) centro.get("servicios");
                            %>
                            <div class="centro-card" onclick="seleccionarCentro(<%= centro.get("id") %>, <%= centro.get("lat") %>, <%= centro.get("lng") %>)">
                                <h6 class="text-primary">
                                    <i class="fas fa-hospital me-2"></i><%= centro.get("nombre") %>
                                </h6>
                                <p class="mb-1">
                                    <i class="fas fa-map-marker-alt me-2"></i>
                                    <%= centro.get("direccion") %>
                                </p>
                                <p class="mb-1">
                                    <i class="fas fa-phone me-2"></i>
                                    <%= centro.get("telefono") %>
                                </p>
                                <p class="mb-1">
                                    <i class="fas fa-clock me-2"></i>
                                    <%= centro.get("horario") %>
                                </p>
                                <p class="mb-1">
                                    <i class="fas fa-user-md me-2"></i>
                                    <%= centro.get("responsable") %>
                                </p>
                                <p class="mb-2">
                                    <i class="fas fa-envelope me-2"></i>
                                    <small><%= centro.get("email") %></small>
                                </p>

                                <div class="mb-2">
                                    <small class="text-muted">Servicios:</small><br>
                                    <% for (String servicio : servicios) { %>
                                    <span class="badge bg-light text-dark me-1 mb-1"><%= servicio %></span>
                                    <% } %>
                                </div>

                                <div class="d-flex justify-content-between align-items-center">
                                        <span class="badge bg-<%= "Hospital Básico".equals(centro.get("tipo")) ? "danger" :
                                                                  "Centro de Salud Tipo A".equals(centro.get("tipo")) ? "primary" : "success" %>">
                                            <%= centro.get("tipo") %>
                                        </span>
                                    <button class="btn btn-outline-primary btn-sm" onclick="verDetalles(<%= centro.get("id") %>)">
                                        <i class="fas fa-info-circle me-1"></i>Detalles
                                    </button>
                                </div>
                            </div>
                            <%
                                    }
                                }
                            %>
                        </div>
                    </div>
                </div>
            </div>

            Información adicional
            <div class="info-section mt-4">
                <div class="row">
                    <div class="col-md-6">
                        <h4><i class="fas fa-syringe me-2"></i>Vacunas Disponibles</h4>
                        <div class="row">
                            <%
                                List<String> vacunasDisponibles = (List<String>) infoAdicional.get("vacunasDisponibles");
                                int count = 0;
                                for (String vacuna : vacunasDisponibles) {
                                    if (count % 6 == 0 && count > 0) {
                            %>
                        </div>
                        <div class="row">
                            <%
                                }
                            %>
                            <div class="col-12">
                                    <span class="servicio-badge">
                                        <i class="fas fa-check me-1"></i><%= vacuna %>
                                    </span>
                            </div>
                            <%
                                    count++;
                                }
                            %>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <h4><i class="fas fa-clipboard-list me-2"></i>Requisitos para Vacunación</h4>
                        <%
                            List<String> requisitos = (List<String>) infoAdicional.get("requisitos");
                            for (String requisito : requisitos) {
                        %>
                        <p class="mb-1">
                            <i class="fas fa-check-circle me-2"></i><%= requisito %>
                        </p>
                        <% } %>

                        <h5 class="mt-3"><i class="fas fa-lightbulb me-2"></i>Recomendaciones</h5>
                        <%
                            List<String> recomendaciones = (List<String>) infoAdicional.get("recomendaciones");
                            for (String recomendacion : recomendaciones) {
                        %>
                        <p class="mb-1">
                            <i class="fas fa-star me-2"></i><%= recomendacion %>
                        </p>
                        <% } %>
                    </div>
                </div>
            </div>

            Contacto de emergencia
            <div class="alert alert-info mt-4">
                <h5><i class="fas fa-phone-alt me-2"></i>Contactos de Emergencia</h5>
                <div class="row">
                    <div class="col-md-4">
                        <strong>Emergencias Médicas:</strong><br>
                        <i class="fas fa-phone me-1"></i> 911
                    </div>
                    <div class="col-md-4">
                        <strong>Ministerio de Salud:</strong><br>
                        <i class="fas fa-phone me-1"></i> 171
                    </div>
                    <div class="col-md-4">
                        <strong>Información Vacunas:</strong><br>
                        <i class="fas fa-phone me-1"></i> 02-381-4400
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

Modal para detalles del centro
<div class="modal fade" id="detallesCentroModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitle">
                    <i class="fas fa-hospital me-2"></i>Detalles del Centro
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="modalBody">
                Contenido dinámico
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-primary" onclick="abrirEnMaps()">
                    <i class="fas fa-directions me-2"></i>Cómo Llegar
                </button>
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

Google Maps API
<script>
    let map;
    let markers = [];
    let infoWindows = [];
    let selectedCentroId = null;

    // Datos de los centros
    const centrosData = [
        <%
        if (centrosSalud != null) {
            for (int i = 0; i < centrosSalud.size(); i++) {
                Map<String, Object> centro = centrosSalud.get(i);
                List<String> servicios = (List<String>) centro.get("servicios");
        %>
        {
            id: <%= centro.get("id") %>,
            nombre: "<%= centro.get("nombre") %>",
            direccion: "<%= centro.get("direccion") %>",
            telefono: "<%= centro.get("telefono") %>",
            lat: <%= centro.get("lat") %>,
            lng: <%= centro.get("lng") %>,
            horario: "<%= centro.get("horario") %>",
            responsable: "<%= centro.get("responsable") %>",
            email: "<%= centro.get("email") %>",
            tipo: "<%= centro.get("tipo") %>",
            servicios: [<% for (int j = 0; j < servicios.size(); j++) { %>"<%= servicios.get(j) %>"<% if (j < servicios.size() - 1) { %>, <% } %><% } %>]
        }<% if (i < centrosSalud.size() - 1) { %>,<% } %>
        <%
            }
        }
        %>
    ];

    function initMap() {
        // Centro del mapa en el Centro Histórico de Quito
        const centroHistorico = { lat: -0.2201, lng: -78.5123 };

        map = new google.maps.Map(document.getElementById("map"), {
            zoom: 15,
            center: centroHistorico,
            mapTypeId: 'roadmap',
            styles: [
                {
                    featureType: 'poi.medical',
                    elementType: 'geometry',
                    stylers: [{ color: '#ffeaa7' }]
                }
            ]
        });

        // Agregar marcadores para cada centro
        centrosData.forEach(centro => {
            const marker = new google.maps.Marker({
                position: { lat: centro.lat, lng: centro.lng },
                map: map,
                title: centro.nombre,
                icon: {
                    url: getMarkerIcon(centro.tipo),
                    scaledSize: new google.maps.Size(40, 40)
                }
            });

            const infoWindow = new google.maps.InfoWindow({
                content: createInfoWindowContent(centro)
            });

            marker.addListener('click', () => {
                // Cerrar todas las ventanas de información
                infoWindows.forEach(iw => iw.close());

                // Abrir la ventana de información del marcador clickeado
                infoWindow.open(map, marker);

                // Centrar el mapa en el marcador
                map.setCenter(marker.getPosition());

                // Seleccionar el centro en la lista
                seleccionarCentro(centro.id, centro.lat, centro.lng);
            });

            markers.push(marker);
            infoWindows.push(infoWindow);
        });

        // Intentar obtener la ubicación del usuario
        if (navigator.geolocation) {
            navigator.geolocation.getCurrentPosition(
                (position) => {
                    const userLocation = {
                        lat: position.coords.latitude,
                        lng: position.coords.longitude
                    };

                    // Agregar marcador de ubicación del usuario
                    new google.maps.Marker({
                        position: userLocation,
                        map: map,
                        title: "Tu ubicación",
                        icon: {
                            url: 'https://maps.google.com/mapfiles/ms/icons/blue-dot.png',
                            scaledSize: new google.maps.Size(32, 32)
                        }
                    });
                },
                () => {
                    console.log("No se pudo obtener la ubicación del usuario");
                }
            );
        }
    }

    function getMarkerIcon(tipo) {
        switch(tipo) {
            case 'Hospital Básico':
                return 'https://maps.google.com/mapfiles/ms/icons/red-dot.png';
            case 'Centro de Salud Tipo A':
                return 'https://maps.google.com/mapfiles/ms/icons/blue-dot.png';
            case 'Centro de Salud Tipo B':
                return 'https://maps.google.com/mapfiles/ms/icons/green-dot.png';
            default:
                return 'https://maps.google.com/mapfiles/ms/icons/blue-dot.png';
        }
    }

    function createInfoWindowContent(centro) {
        return `
                <div style="max-width: 300px;">
                    <h6><strong>${centro.nombre}</strong></h6>
                    <p><i class="fas fa-map-marker-alt"></i> ${centro.direccion}</p>
                    <p><i class="fas fa-phone"></i> ${centro.telefono}</p>
                    <p><i class="fas fa-clock"></i> ${centro.horario}</p>
                    <p><i class="fas fa-user-md"></i> ${centro.responsable}</p>
                    <button class="btn btn-primary btn-sm" onclick="verDetalles(${centro.id})">
                        <i class="fas fa-info-circle"></i> Ver Detalles
                    </button>
                </div>
            `;
    }

    function seleccionarCentro(id, lat, lng) {
        // Remover selección anterior
        document.querySelectorAll('.centro-card').forEach(card => {
            card.classList.remove('selected');
        });

        // Seleccionar nuevo centro
        const centroCards = document.querySelectorAll('.centro-card');
        if (centroCards[id - 1]) {
            centroCards[id - 1].classList.add('selected');
        }

        // Centrar mapa
        map.setCenter({ lat: lat, lng: lng });
        map.setZoom(17);

        selectedCentroId = id;
    }

    function verDetalles(id) {
        const centro = centrosData.find(c => c.id === id);
        if (!centro) return;

        document.getElementById('modalTitle').innerHTML =
            `<i class="fas fa-hospital me-2"></i>${centro.nombre}`;

        const serviciosHtml = centro.servicios.map(s =>
            `<span class="badge bg-primary me-1 mb-1">${s}</span>`
        ).join('');

        document.getElementById('modalBody').innerHTML = `
                <div class="row">
                    <div class="col-md-6">
                        <h6><i class="fas fa-info-circle me-2"></i>Información General</h6>
                        <p><strong>Tipo:</strong> ${centro.tipo}</p>
                        <p><strong>Dirección:</strong> ${centro.direccion}</p>
                        <p><strong>Teléfono:</strong> ${centro.telefono}</p>
                        <p><strong>Email:</strong> ${centro.email}</p>
                        <p><strong>Horario:</strong> ${centro.horario}</p>
                        <p><strong>Responsable:</strong> ${centro.responsable}</p>
                    </div>
                    <div class="col-md-6">
                        <h6><i class="fas fa-cogs me-2"></i>Servicios Disponibles</h6>
                        <div class="mb-3">
                            ${serviciosHtml}
                        </div>
                        <h6><i class="fas fa-map-marker-alt me-2"></i>Ubicación</h6>
                        <p>Latitud: ${centro.lat}</p>
                        <p>Longitud: ${centro.lng}</p>
                    </div>
                </div>
            `;

        selectedCentroId = id;
        new bootstrap.Modal(document.getElementById('detallesCentroModal')).show();
    }

    function abrirEnMaps() {
        if (selectedCentroId) {
            const centro = centrosData.find(c => c.id === selectedCentroId);
            if (centro) {
                const url = `https://www.google.com/maps/dir/?api=1&destination=${centro.lat},${centro.lng}`;
                window.open(url, '_blank');
            }
        }
    }

    function mostrarTodosCentros() {
        // Mostrar todos los marcadores
        markers.forEach(marker => marker.setVisible(true));

        // Ajustar el mapa para mostrar todos los marcadores
        const bounds = new google.maps.LatLngBounds();
        centrosData.forEach(centro => {
            bounds.extend(new google.maps.LatLng(centro.lat, centro.lng));
        });
        map.fitBounds(bounds);
    }

    function centrarMapa() {
        const centroHistorico = { lat: -0.2201, lng: -78.5123 };
        map.setCenter(centroHistorico);
        map.setZoom(15);
    }

    // Inicializar el mapa cuando se carga la página
    window.onload = function() {
        initMap();
    };
</script>

Cargar Google Maps API
<script async defer
        src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBFw0Qbyq9zTFTd-tUY6dOWTgHz-TK7VFC&callback=initMap">
</script>
</body>
</html>
