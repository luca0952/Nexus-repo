<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Nexus - Inicio</title>

<link rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/estilos/estilo.css?v=8.0">
</head>
<body>

	<header>
		<a href="index.jsp" class="brand-logo"> <img
			src="fotos/logo_nexus.png" alt="Logo Nexus"> <span>Nexus</span>
		</a>

		<nav>
			<a href="index.jsp">Inicio</a> 
			<a href="#que-es">Qué es</a> 
			<a href="#estadisticas">Estadísticas</a> 
			<a href="#nosotros">Nosotros</a>
			<a href="ListaSv">Gestión de datos</a>
		</nav>

	</header>

	<main class="hero-section">
		<div class="hero-content">
			<div class="pill-badge">
				<span class="pill-dot"></span> Sistema de Registro de Personas
			</div>

			<h1 class="main-title">NEXUS</h1>

			<p class="main-slogan">"Personas que buscan, personas que
				importan"</p>
			<p class="main-description">Sistema de gestión centralizada para
				la localización y registro de personas.</p>

			<div class="hero-actions">
				<a href="CrearFormularioSv" class="btn-primary">Registrar
					Persona</a> <a href="ListaSv" class="btn-link">Ver Listado</a>
			</div>
		</div>
	</main>

	<section id="que-es" class="que-es-section">
		<div class="que-es-container">
			<h2 class="que-es-title">Qué es el proyecto "Nexus"</h2>
			<p class="que-es-subtitle">Es un sistema que busca agilizar la
				búsqueda y localización de personas, pensado para conectar reportes
				comunitarios.</p>

			<div class="que-es-grid">
				<!-- Columna 1 -->
				<div class="que-es-col">
					<div class="que-es-line"></div>
					<h3>El problema</h3>
					<p>Cuando una persona desaparece la información suele quedar
						dispersa, perdiendo gran cantidad de horas para organizar una
						búsqueda efectiva y coordinada.</p>
				</div>

				<div class="que-es-col">
					<div class="que-es-line"></div>
					<h3>La solución</h3>
					<p>La solucion que proponemos es pagina web, donde cualquier
						ciudadano puede cargar reportes verificables con fotografía,
						datos, contacto y ubicación exacta para su busqueda inmediata.</p>
				</div>

				<!-- Columna 3 -->
				<div class="que-es-col">
					<div class="que-es-line"></div>
					<h3>Como funciona</h3>
					<p>Nuestro proyecto empieza con un reporte que adjunta los
						datos puestos por los ciudadanos para la obtencion de datos sobre
						el caso o el inicio de una busqueda.</p>
				</div>
			</div>
		</div>
	</section>

<section id="estadisticas" class="section-container">
		<div class="section-header">
			<h2 class="section-title">Estadísticas en Argentina</h2>
			<p class="section-subtitle">Panorámica general del impacto de las
				búsquedas en el país</p>
		</div>

		<div class="stats-grid">
			<div class="stat-card">
				<div class="stat-number">65%</div>
				<h4>Resolución Temprana</h4>
				<p>Porcentaje de casos resueltos dentro de las primeras 48 horas
					tras el reporte inicial.</p>
			</div>

			<div class="stat-card">
				<div class="stat-number">55%</div>
				<h4>Menores y Jóvenes</h4>
				<p>De las alertas registradas corresponden a niños, niñas y
					adolescentes en territorio nacional.</p>
			</div>

			<div class="stat-card">
				<div class="stat-number">80%</div>
				<h4>Efectividad Digital</h4>
				<p>Aumento en la tasa de hallazgo mediante la difusión
					centralizada en herramientas en línea.</p>
			</div>
		</div>
	</section>

	<section id="nosotros" class="section-container">
		<div class="section-header">
			<h2 class="section-title">Sobre Nosotros</h2>
			<p class="section-subtitle">Conoce el propósito detrás del
				proyecto NEXUS</p>
		</div>

		<div class="nosotros-content">
			<div class="nosotros-text">
				<p>Nosotros somos un equipo formado por 5 integrantes que
					tratamos de buscar soluciones para las familias que buscan a un
					familiar desaparecido/a o tambien personas con alzheimer que no
					puedan regresar a sus casas.</p>
				<p>Somos una plataforma diseñada para centralizar, organizar y
					acelerar la carga de datos de personas buscadas en Argentina,
					brindando herramientas ágiles para el registro y seguimiento.</p>
			</div>

			<div class="nosotros-features">
				<div class="feature-item">
					<div class="feature-icon">✓</div>
					<div>
						<h5>Centralización Eficiente</h5>
						<p>Toda la información reunida en un solo lugar seguro.</p>
					</div>
				</div>

				<div class="feature-item">
					<div class="feature-icon">✓</div>
					<div>
						<h5>Respuestas Rápidas</h5>
						<p>Gestión directa de formularios sin intermediarios
							innecesarios.</p>
					</div>
				</div>

				<div class="feature-item">
					<div class="feature-icon">✓</div>
					<div>
						<h5>Compromiso Social</h5>
						<p>Construido para brindar apoyo real a la comunidad.</p>
					</div>
				</div>
			</div>
		</div>
	</section>

	<section id="motivo" class="section-container">
		<div class="section-header">
			<h2 class="section-title">¿Por qué elegimos este proyecto?</h2>
			<p class="section-subtitle">Nuestra motivación para desarrollar
				NEXUS</p>
		</div>

		<div class="motivo-card">
			<div class="motivo-content">
				<h3>Respuesta a una problemática crítica</h3>
				<p>
					Elegimos este proyecto llamado <strong>"NEXUS"</strong> para tratar
					de reducir la cantidad de desaparecidos, que se difunda lo mas
					rapido posible y poder identificar a la persona atravez de los
					datos mandados.
				</p>
				<p>Entendemos que en situaciones de búsqueda, el tiempo y la
					organización son determinantes. Desarrollamos esta solución
					tecnológica para acortar tiempos de respuesta y simplificar la
					carga de datos clave.</p>
			</div>
		</div>
	</section>

<footer>
		<p>&copy; 2026 NEXUS.</p>
	</footer>

</body>
</html>