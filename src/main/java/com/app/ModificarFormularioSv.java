package com.app;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/ModificarFormularioSv")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class ModificarFormularioSv extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/ListaSv");
            return;
        }

        String sql = "SELECT * FROM personas WHERE id = ?";

        try (Connection conn = ConexionBD.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, Integer.parseInt(idStr));
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String nombreCompleto = rs.getString("nombre");
                    String nombre = nombreCompleto;
                    String apellido = "";

                    int espacioIdx = nombreCompleto.indexOf(" ");
                    if (espacioIdx > 0) {
                        nombre = nombreCompleto.substring(0, espacioIdx);
                        apellido = nombreCompleto.substring(espacioIdx + 1);
                    }

                    request.setAttribute("id", rs.getInt("id"));
                    request.setAttribute("nombre", nombre);
                    request.setAttribute("apellido", apellido);
                    request.setAttribute("edad", rs.getInt("edad"));
                    request.setAttribute("genero", rs.getString("genero"));
                    request.setAttribute("telefono", rs.getString("telefono"));
                    request.setAttribute("visto_fecha", rs.getString("Visto_fecha"));
                    request.setAttribute("lugar_visto", rs.getString("lugar_visto"));
                    request.setAttribute("fotoActual", rs.getString("foto"));
                }
            }
            request.getRequestDispatcher("/vistas/modificarPersona.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error al cargar datos: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        int edad = Integer.parseInt(request.getParameter("edad"));
        String genero = request.getParameter("genero");
        String telefono = request.getParameter("telefono");
        String vistoFecha = request.getParameter("visto_fecha");
        String lugarVisto = request.getParameter("lugar_visto");
        String fotoActual = request.getParameter("fotoActual");

        String nombreCompleto = (nombre != null ? nombre.trim() : "") + " " + (apellido != null ? apellido.trim() : "");

        Part filePart = request.getPart("foto");
        String fileName = extractFileName(filePart);
        String finalFileName = fotoActual;

        if (fileName != null && !fileName.isEmpty() && !fileName.equals("default.jpg")) {
            String uploadPath = getServletContext().getRealPath("") + File.separator + "fotos";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            finalFileName = System.currentTimeMillis() + "_" + fileName;
            filePart.write(uploadPath + File.separator + finalFileName);
        }
                //Aun no probado 
        if (nombre == null || nombre.isBlank() ||
    apellido == null || apellido.isBlank() ||
    telefono == null || telefono.isBlank() ||
    lugarVisto == null || lugarVisto.isBlank()) {

    response.sendRedirect("index.jsp");
    return;
}
        String sql = "UPDATE personas SET nombre=?, edad=?, genero=?, telefono=?, Visto_fecha=?, lugar_visto=?, foto=? WHERE id=?";

        try (Connection conn = ConexionBD.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, nombreCompleto);
            ps.setInt(2, edad);
            ps.setString(3, genero);
            ps.setString(4, telefono);
            ps.setString(5, vistoFecha);
            ps.setString(6, lugarVisto);
            ps.setString(7, finalFileName);
            ps.setInt(8, id);

            ps.executeUpdate();
            response.sendRedirect(request.getContextPath() + "/ListaSv?modificado=true");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error al actualizar: " + e.getMessage());
        }
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String content : contentDisp.split(";")) {
            if (content.trim().startsWith("filename")) {
                String name = content.substring(content.indexOf("=") + 2, content.length() - 1);
                return name.isEmpty() ? null : name;
            }
        }
        return null;
    }
}