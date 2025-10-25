
<%@ page import="java.sql.*" %>
<%@ page import="Clases.DatabaseHelper" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");

    String id = request.getParameter("id");
    String titulo = request.getParameter("titulo");
    String descripcion = request.getParameter("descripcion");
    String creador = request.getParameter("creador");
    String imagen = request.getParameter("imagen");

    DatabaseHelper db = new DatabaseHelper();
    Connection conn = db.getConnection();

    if (id == null || id.isEmpty()) {
        PreparedStatement ps = conn.prepareStatement(
            "INSERT INTO juegos (titulo, descripcion, creador, imagen) VALUES (?,?,?,?)"
        );
        ps.setString(1, titulo);
        ps.setString(2, descripcion);
        ps.setString(3, creador);
        ps.setString(4, imagen);
        ps.executeUpdate();
        ps.close();
    } else {
        PreparedStatement ps = conn.prepareStatement(
            "UPDATE juegos SET titulo=?, descripcion=?, creador=?, imagen=? WHERE id=?"
        );
        ps.setString(1, titulo);
        ps.setString(2, descripcion);
        ps.setString(3, creador);
        ps.setString(4, imagen);
        ps.setInt(5, Integer.parseInt(id));
        ps.executeUpdate();
        ps.close();
    }

    db.close();
    response.sendRedirect("Principal.jsp");
%>