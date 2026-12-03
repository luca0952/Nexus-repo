package com.app;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/CrearFormularioSv")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class CrearFormularioSv extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/vistas/CrearPersona.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String edadStr = request.getParameter("edad");
        String genero = request.getParameter("genero");
        String telefono = request.getParameter("telefono");
        String vistoFecha = request.getParameter("visto_fecha");
        String lugarVisto = request.getParameter("lugar_visto");

        String nombreCompleto = (nombre != null ? nombre.trim() : "")
                + " "
                + (apellido != null ? apellido.trim() : "");

        Part filePart = request.getPart("foto");
        String fileName = extractFileName(filePart);

        String uploadPath = getServletContext().getRealPath("")
                + File.separator + "fotos";

        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String savedFileName = System.currentTimeMillis() + "_" + fileName;

        filePart.write(uploadPath + File.separator + savedFileName);

       if (nombre == null || nombre.isBlank() ||
    apellido == null || apellido.isBlank() ||
    telefono == null || telefono.isBlank() ||
    lugarVisto == null || lugarVisto.isBlank()) {

    response.sendRedirect("index.jsp");
    return;
}
                
        String sql = "INSERT INTO personas "
                + "(nombre, edad, genero, telefono, Visto_fecha, lugar_visto, foto) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = ConexionBD.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, nombreCompleto);
            ps.setInt(2, Integer.parseInt(edadStr));
            ps.setString(3, genero);
            ps.setString(4, telefono);
            ps.setString(5, vistoFecha);
            ps.setString(6, lugarVisto);
            ps.setString(7, savedFileName);

            ps.executeUpdate();

            response.sendRedirect(
                request.getContextPath() + "/vistas/CrearPersona.jsp?exito=true"
            );

        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.getWriter().println(
                "Error al guardar los datos: " + e.getMessage()
            );
        }
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");

        for (String content : contentDisp.split(";")) {
            if (content.trim().startsWith("filename")) {
                return content.substring(
                    content.indexOf("=") + 2,
                    content.length() - 1
                );
            }
        }

        return "default.jpg";
    }
}