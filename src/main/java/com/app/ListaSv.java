
package com.app;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ListaSv")
public class ListaSv extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, String>> listaPersonas = new ArrayList<>();

        String sql = "SELECT id, nombre, edad, genero, telefono, " +
                     "Visto_fecha, lugar_visto, foto " +
                     "FROM personas ORDER BY id DESC";

        try (Connection conn = ConexionBD.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, String> persona = new HashMap<>();

                persona.put("id", String.valueOf(rs.getInt("id")));
                persona.put("nombre", rs.getString("nombre"));
                persona.put("edad", String.valueOf(rs.getInt("edad")));
                persona.put("genero", rs.getString("genero"));
                persona.put("telefono", rs.getString("telefono"));
                persona.put("visto_fecha", rs.getString("Visto_fecha"));
                persona.put("lugar_visto", rs.getString("lugar_visto"));
                persona.put("foto", rs.getString("foto"));

                listaPersonas.add(persona);
            }

            request.setAttribute("listaPersonas", listaPersonas);

            request.getRequestDispatcher("/vistas/listadoPersona.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println(
                "Error al obtener la lista: " + e.getMessage()
            );
        }
    }
}