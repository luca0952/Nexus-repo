<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Map"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Nexus - Listado de Personas</title>
<link rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/estilos/estilo.css?v=4.0">
</head>
<body class="nexus-listado-body">

	<header class="nexus-header">
		<a href="${pageContext.request.contextPath}/index.jsp"
			class="brand-logo"> <img
			src="${pageContext.request.contextPath}/fotos/logo_nexus.png"
			alt="Logo Nexus"> <span>Nexus</span>
		</a>
		<nav>
			<a href="${pageContext.request.contextPath}/index.jsp">Inicio</a> <a
				href="${pageContext.request.contextPath}/index.jsp#ventajas">Cómo
				Funciona</a> <a
				href="${pageContext.request.contextPath}/index.jsp#estadisticas">Estadísticas</a>
			<a href="${pageContext.request.contextPath}/index.jsp#nosotros">Nosotros</a>
			<a href="${pageContext.request.contextPath}/ListaSv" class="active">Gestión
				de datos</a>
		</nav>
	</header>

	<section class="banner-nexus-ref">
		<div class="banner-search-row">
			<div class="search-box-ref">
				<span class="user-icon">👤</span> <input type="text"
					id="searchInput" onkeyup="filtrarYOrdenar()"
					placeholder="Nombre y Apellido completo..."> <span
					class="search-icon-right">🔍</span>
			</div>
		</div>

		<div class="banner-text-block">
			<h1 class="title-bold">Cada búsqueda,</h1>
			<h2 class="title-faded">importa</h2>
		</div>
	</section>

	<!-- Sección Inferior con Fondo Claro y Selector + Tarjetas en Grilla -->
	<section class="content-nexus-ref">
		<div class="order-container-ref">
			<label for="orderSelect">Ordenar lista:</label> <select
				id="orderSelect" onchange="filtrarYOrdenar()">
				<option value="reciente">Más reciente</option>
				<option value="antiguo">Más antiguo</option>
			</select>
		</div>

		<div class="cards-grid-ref" id="cardsGrid">
			<%
			List<Map<String, String>> personas = (List<Map<String, String>>) request.getAttribute("listaPersonas");
			if (personas != null && !personas.isEmpty()) {
				for (Map<String, String> p : personas) {
			%>
			<div class="card-box-ref"
				data-nombre="<%=p.get("nombre").toLowerCase()%>"
				data-id="<%=p.get("id")%>">

				<div class="card-head-title"><%=p.get("nombre")%></div>

				<div class="card-avatar">
					<img
						src="${pageContext.request.contextPath}/fotos/<%= p.get("foto") %>"
						alt="<%= p.get("nombre") %>"
						onerror="this.src='${pageContext.request.contextPath}/fotos/logo_nexus.png'">
				</div>

				<div class="card-details">
					<p>
						<strong>Edad:</strong>
						<%=p.get("edad")%>
						años
					</p>
					<p>
						<strong>Última vez visto:</strong>
						<%=p.get("lugar_visto")%></p>
					<p>
						<strong>Fecha:</strong>
						<%=p.get("visto_fecha")%></p>
					<p>
						<strong>Contacto:</strong>
						<%=p.get("telefono")%></p>
				</div>
				<div
					style="display: flex; gap: 10px; width: 100%; margin-top: 1rem;">
					<a
						href="<%=request.getContextPath()%>/ModificarFormularioSv?id=<%=p.get("id")%>"
						style="flex: 1; text-align: center; background-color: #12181f; color: #ffffff; padding: 8px 12px; border-radius: 10px; text-decoration: none; font-size: 0.85rem; font-weight: 600;">
						Modificar </a>

					<button type="button" data-id="<%=p.get("id")%>"
						data-nombre="<%=p.get("nombre")%>"
						onclick="confirmarBorrado(this)"
						style="flex: 1; background-color: #dc2626; color: #ffffff; border: none; padding: 8px 12px; border-radius: 10px; font-size: 0.85rem; font-weight: 600; cursor: pointer;">
						Borrar</button>
				</div>
			</div>
			<%
			}
			} else {
			%>
			<p class="no-data-ref">No hay registros cargados actualmente en
				el sistema.</p>
			<%
			}
			%>
		</div>
	</section>

	<footer>
		<p>&copy; 2026 NEXUS - Todos los derechos reservados.</p>
	</footer>

	<script>
        function filtrarYOrdenar() {
            const input = document.getElementById('searchInput').value.toLowerCase();
            const selectOrder = document.getElementById('orderSelect').value;
            const grid = document.getElementById('cardsGrid');
            const cards = Array.from(grid.getElementsByClassName('card-box-ref'));

            cards.forEach(card => {
                const nombre = card.getAttribute('data-nombre');
                if (nombre.includes(input)) {
                    card.style.display = "flex";
                } else {
                    card.style.display = "none";
                }
            });

            cards.sort((a, b) => {
                const idA = parseInt(a.getAttribute('data-id'));
                const idB = parseInt(b.getAttribute('data-id'));
                return selectOrder === 'reciente' ? idB - idA : idA - idB;
            });

            cards.forEach(card => grid.appendChild(card));
        }
    </script>
	<div class="modal-overlay" id="modalConfirmarBorrar"
		style="display: none;">
		<div class="modal-card">
			<h3 style="color: #ffffff; margin-top: 0;">¿Estás seguro?</h3>
			<p style="color: #a0aec0; font-size: 0.95rem;">
				Estás a punto de eliminar el reporte de <strong
					id="nombrePersonaBorrar" style="color: #ffffff;"></strong>. Esta
				acción no se puede deshacer.
			</p>

			<form action="${pageContext.request.contextPath}/BorrarFormularioSv"
				method="POST" style="display: flex; gap: 12px; margin-top: 1.5rem;">
				<input type="hidden" name="id" id="inputIdBorrar">
				<button type="submit"
					style="flex: 1; background-color: #dc2626; color: white; border: none; padding: 10px; border-radius: 12px; font-weight: 700; cursor: pointer;">
					Sí, eliminar</button>
				<button type="button" onclick="cerrarModalBorrar()"
					style="flex: 1; background-color: rgba(255, 255, 255, 0.1); color: white; border: none; padding: 10px; border-radius: 12px; font-weight: 600; cursor: pointer;">
					Cancelar</button>
			</form>
		</div>
	</div>

<div class="modal-overlay" id="modalConfirmarBorrar" style="display: none;">
    <div class="modal-card">
        <h3 style="color: #ffffff; margin-top: 0;">¿Estás seguro?</h3>
        <p style="color: #a0aec0; font-size: 0.95rem;">
            Estás a punto de eliminar el reporte de <strong id="nombrePersonaBorrar" style="color: #ffffff;"></strong>. Esta acción no se puede deshacer.
        </p>
        
        <form action="<%= request.getContextPath() %>/BorrarFormularioSv" method="POST" style="display: flex; gap: 12px; margin-top: 1.5rem;">
            <input type="hidden" name="id" id="inputIdBorrar">
            <button type="submit" style="flex: 1; background-color: #dc2626; color: white; border: none; padding: 10px; border-radius: 12px; font-weight: 700; cursor: pointer;">
                Sí, eliminar
            </button>
            <button type="button" onclick="cerrarModalBorrar()" style="flex: 1; background-color: rgba(255,255,255,0.1); color: white; border: none; padding: 10px; border-radius: 12px; font-weight: 600; cursor: pointer;">
                Cancelar
            </button>
        </form>
    </div>
</div>

<%
    if ("true".equals(request.getParameter("eliminado"))) {
%>
<div class="modal-overlay" id="modalEliminadoExito">
    <div class="modal-card">
        <div class="checkmark-circle">
            <span class="checkmark">✓</span>
        </div>
        <h3 style="color: #ffffff;">Formulario eliminado correctamente</h3>
        <p style="color: #a0aec0;">El registro ha sido borrado de la base de datos.</p>
    </div>
</div>
<script>
    setTimeout(function() {
        window.location.href = "<%= request.getContextPath() %>/ListaSv";
    }, 2500);
</script>
<%
    }
%>

<script>
    function confirmarBorrado(boton) {
        const id = boton.getAttribute('data-id');
        const nombre = boton.getAttribute('data-nombre');
        
        document.getElementById('inputIdBorrar').value = id;
        document.getElementById('nombrePersonaBorrar').innerText = nombre;
        document.getElementById('modalConfirmarBorrar').style.display = 'flex';
    }

    function cerrarModalBorrar() {
        document.getElementById('modalConfirmarBorrar').style.display = 'none';
    }
</script>
</body>
</html>