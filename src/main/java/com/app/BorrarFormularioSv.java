package com.app;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BorrarFormularioSv")
public class BorrarFormularioSv extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");

        if (idStr != null && !idStr.isEmpty()) {
            String sql = "DELETE FROM personas WHERE id = ?";

            try (Connection conn = ConexionBD.getConexion();
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setInt(1, Integer.parseInt(idStr));
                ps.executeUpdate();

                // Redirige al listado con el parámetro eliminado=true para mostrar el modal
                response.sendRedirect(request.getContextPath() + "/ListaSv?eliminado=true");

            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().println("Error al eliminar el registro: " + e.getMessage());
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/ListaSv");
        }
    }
}