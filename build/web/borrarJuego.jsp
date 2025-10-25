

<%@ page import="java.sql.*" %>
<%@ page import="Clases.DatabaseHelper" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String id = request.getParameter("id");

    if (id != null) {
        DatabaseHelper db = new DatabaseHelper();
        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement("DELETE FROM juegos WHERE id=?");
        ps.setInt(1, Integer.parseInt(id));
        ps.executeUpdate();
        ps.close();
        db.close();
    }

    response.sendRedirect("Principal.jsp");
%>
