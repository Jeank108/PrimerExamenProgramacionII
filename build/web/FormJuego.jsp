
<%@ page import="java.sql.*" %>
<%@ page import="Clases.DatabaseHelper" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String id = request.getParameter("id");
    String titulo = "", descripcion = "", creador = "", imagen = "";

    if (id != null) {
        DatabaseHelper db = new DatabaseHelper();
        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM juegos WHERE id=?");
        ps.setInt(1, Integer.parseInt(id));
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            titulo = rs.getString("titulo");
            descripcion = rs.getString("descripcion");
            creador = rs.getString("creador");
            imagen = rs.getString("imagen");
        }
        rs.close();
        ps.close();
        db.close();
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title><%= (id == null ? "Agregar" : "Editar") %> Juego</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <div class="container mt-4">
    <h2><%= (id == null ? "Agregar" : "Editar") %> Juego</h2>
    <form action="guardarJuego.jsp" method="post">
        <input type="hidden" name="id" value="<%= id == null ? "" : id %>">

        <div class="mb-3">
            <label class="form-label">Título</label>
            <input type="text" name="titulo" class="form-control" value="<%= titulo %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Descripción</label>
            <textarea name="descripcion" class="form-control" required><%= descripcion %></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">Creador</label>
            <input type="text" name="creador" class="form-control" value="<%= creador %>">
        </div>

        <div class="mb-3">
            <label class="form-label">URL de Imagen</label>
            <input type="text" name="imagen" class="form-control" value="<%= imagen %>" required>
        </div>

        <button type="submit" class="btn btn-success">Guardar</button>
       
    </form>
    </body>
</html>
