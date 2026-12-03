<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nexus - Registrar Persona</title>
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/estilos/estilo.css?v=6.0">    
    
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
</head>
<body>

    <header>
        <a href="${pageContext.request.contextPath}/index.jsp" class="brand-logo">
            <img src="${pageContext.request.contextPath}/fotos/logo_nexus.png" alt="Logo Nexus">
            <span>Nexus</span>
        </a>
        <nav>
            <a href="${pageContext.request.contextPath}/index.jsp">Inicio</a>
            <a href="${pageContext.request.contextPath}/index.jsp#ventajas">Cómo Funciona</a>
            <a href="${pageContext.request.contextPath}/index.jsp#estadisticas">Estadísticas</a>
            <a href="${pageContext.request.contextPath}/index.jsp#nosotros">Nosotros</a>
            <a href="${pageContext.request.contextPath}/ListaSv">Gestión de datos</a>
        </nav>
    </header>

    <main class="form-container">
        <div class="meta-form-card">
            
            <h2 class="meta-form-title">Registrar Persona en Nexus</h2>
            <p class="meta-form-subtitle">Ingresa la información básica para dar de alta una nueva búsqueda en el sistema centralizado.</p>
            
            <form action="${pageContext.request.contextPath}/CrearFormularioSv" method="POST" enctype="multipart/form-data">
                
                <div class="meta-form-group">
                    <label class="meta-label">Nombre y Apellido</label>
                    <div class="meta-row-2">
                        <input type="text" name="nombre" placeholder="Nombre" required>
                        <input type="text" name="apellido" placeholder="Apellido" required>
                    </div>
                </div>

                <div class="meta-form-group">
                    <div class="meta-row-2">
                        <div>
                            <label class="meta-label">Edad</label>
                            <input type="number" name="edad" placeholder="Edad" min="0" required>
                        </div>
                        <div>
                            <label class="meta-label">Género</label>
                            <select name="genero" required>
                                <option value="" disabled selected>Selecciona tu género</option>
                                <option value="Masculino">Masculino</option>
                                <option value="Femenino">Femenino</option>
                                <option value="Otro">Otro</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="meta-form-group">
                    <label class="meta-label">Número de celular o teléfono de contacto</label>
                    <input type="tel" name="telefono" placeholder="Número de celular o teléfono" required>
                </div>

                <div class="meta-form-group">
                    <label class="meta-label">Día de la desaparición</label>
                    <input type="date" name="visto_fecha" required>
                </div>

                <div class="meta-form-group">
                    <label class="meta-label">Lugar visto por última vez</label>
                    <div class="input-map-group">
                        <input type="text" id="lugar_visto" name="lugar_visto" placeholder="Ubicación o punto de referencia" required>
                        <button type="button" class="btn-open-map" onclick="abrirModalMapa()">📍 Mapa</button>
                    </div>
                </div>

                <div class="meta-form-group">
                    <label class="meta-label">Fotografía reciente</label>
                    <input type="file" name="foto" accept="image/*" class="file-input" required>
                </div>

                <div class="meta-actions">
                    <button type="submit" class="meta-btn-submit">Registrar Persona</button>
                    <a href="${pageContext.request.contextPath}/index.jsp" class="meta-btn-cancel">Cancelar</a>
                </div>

            </form>
        </div>
    </main>

    <div class="modal-overlay" id="mapModal" style="display: none;">
        <div class="modal-map-card">
            <div class="modal-map-header">
                <h3>Selecciona la ubicación en Argentina</h3>
                <span class="close-map-btn" onclick="cerrarModalMapa()">&times;</span>
            </div>
            <p class="map-instructions">Haz clic en cualquier lugar del mapa para colocar el marcador y obtener la dirección.</p>

            <div id="map"></div>

            <div class="selected-address-preview">
                <strong>Dirección seleccionada:</strong> 
                <span id="addressText">Haz clic en el mapa...</span>
            </div>

            <div class="modal-map-actions">
                <button type="button" class="btn-confirm-map" onclick="confirmarUbicacion()">Confirmar Dirección</button>
                <button type="button" class="btn-cancel-map" onclick="cerrarModalMapa()">Cancelar</button>
            </div>
        </div>
    </div>

    <% 
        String exito = request.getParameter("exito");
        if ("true".equals(exito)) { 
    %>
    <div class="modal-overlay" id="modalExito">
        <div class="modal-card">
            <div class="checkmark-circle">
                <span class="checkmark">✓</span>
            </div>
            <h3>Registro exitoso</h3>
            <p>La persona ha sido registrada en el sistema de manera correcta.</p>
            <p class="redirect-text">Redirigiendo al inicio en unos segundos...</p>
        </div>
    </div>

    <script>
        setTimeout(function() {
            window.location.href = "${pageContext.request.contextPath}/index.jsp";
        }, 3000);
    </script>
    <% } %>

    <% 
        String errorParam = request.getParameter("error");
        if ("invalid".equals(errorParam)) { 
    %>
    <div class="modal-overlay" id="modalError">
        <div class="modal-card modal-card-error">
            <div class="error-circle">
                <span class="error-cross">✕</span>
            </div>
            <h3 style="color: #ef4444;">Error información no válida</h3>
            <p>El sistema centralizado ha detectado datos incoherentes o no válidos en el reporte.</p>
            <button type="button" class="btn-confirm-map" style="background-color: #ef4444; color: white; margin-top: 1rem;" onclick="cerrarModalError()">Intentar de nuevo</button>
        </div>
    </div>

    <script>
        function cerrarModalError() {
            document.getElementById('modalError').style.display = 'none';
            window.history.replaceState({}, document.title, window.location.pathname);
        }
    </script>
    <% } %>

    <footer>
        <p>&copy; 2026 NEXUS.</p>
    </footer>

    <script>

    let map = null;
    let marker = null;
    let direccionTemp = "";

    function abrirModalMapa() {

        const modal = document.getElementById("mapModal");

        modal.style.display = "flex";

        if (typeof L === "undefined") {
            alert("No se pudo cargar el mapa. Verifica tu conexión a Internet.");
            return;
        }

        if (!map) {

            map = L.map("map").setView(
                [-34.6037, -58.3816],
                12
            );

            L.tileLayer(
                "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                {
                    maxZoom: 19,
                    attribution: "&copy; OpenStreetMap"
                }
            ).addTo(map);

            map.on("click", function(e) {

                const lat = e.latlng.lat;
                const lng = e.latlng.lng;

                direccionTemp =
                    "Coordenadas: " +
                    lat.toFixed(5) + ", " +
                    lng.toFixed(5);

                document.getElementById("addressText").innerText =
                    "Obteniendo dirección...";

                if (marker) {
                    marker.setLatLng(e.latlng);
                } else {
                    marker = L.marker(e.latlng).addTo(map);
                }

                const url =
                    "https://nominatim.openstreetmap.org/reverse" +
                    "?format=jsonv2" +
                    "&lat=" + lat +
                    "&lon=" + lng +
                    "&zoom=18" +
                    "&addressdetails=1";

                fetch(url, {
                    headers: {
                        "Accept-Language": "es"
                    }
                })

                .then(response => {

                    if (!response.ok) {
                        throw new Error("Error al obtener dirección");
                    }

                    return response.json();

                })

                .then(data => {

                    if (data && data.display_name) {

                        direccionTemp = data.display_name;

                    }

                    document.getElementById("addressText").innerText =
                        direccionTemp;

                })

                .catch(error => {

                    console.error("Error del mapa:", error);

                    document.getElementById("addressText").innerText =
                        direccionTemp;

                });

            });
        }

        setTimeout(function() {
            map.invalidateSize();
        }, 300);
    }


    // Cerrar el modal
    function cerrarModalMapa() {

        document.getElementById("mapModal").style.display = "none";

    }


    function confirmarUbicacion() {

        if (!direccionTemp) {

            alert("Primero debes seleccionar una ubicación en el mapa.");
            return;

        }

        document.getElementById("lugar_visto").value = direccionTemp;

        cerrarModalMapa();

    }

    </script>

</body>
</html>