<%-- 
    Document   : Principal
    Created on : 25 oct 2025, 8:20:45 a. m.
    Author     : Jean Carlo Badilla
--%>
<%@ page import="java.sql.*" %>
<%@ page import="Clases.DatabaseHelper" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Pagina Para juegos</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <h1>Bienvenidos a la pagina de juegos</h1>
        <div class="container mt-4">
    <h2 class="text-center mb-4"> Juegos</h2>
    <a href="FormJuego.jsp" class="btn btn-primary mb-3">Agregar Juego</a>

    <div class="row">
        <%
            DatabaseHelper db = new DatabaseHelper();
            Connection conn = db.getConnection();
            Statement st = conn.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM juegos");

            while (rs.next()) {
        %>
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm">
                <img src="<%= rs.getString("imagen") %>" class="card-img-top" style="height:200px;object-fit:cover;">
                <div class="card-body">
                    <h5 class="card-title"><%= rs.getString("titulo") %></h5>
                    <p class="card-text"><%= rs.getString("descripcion") %></p>
                    <p><span class="badge bg-info text-dark"><%= rs.getString("creador") %></span></p>
                    <a href="FormJuego.jsp?id=<%= rs.getInt("id") %>" class="btn btn-warning btn-sm">Editar</a>
                    <a href="borrarJuego.jsp?id=<%= rs.getInt("id") %>" class="btn btn-danger btn-sm" onclick="return confirm('¿Eliminar este juego?')">Eliminar</a>
                </div>
            </div>
        </div>
        <%
            }
            rs.close();
            st.close();
            db.close();
        %>
    </div>
</div>
    </body>
</html>
