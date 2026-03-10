<%-- 
    Document   : actualizar
    Created on : 10/03/2026, 10:34:09 AM
    Author     : abrah
--%>

<%@page import="java.sql.*"%>
<%
    String id = request.getParameter("txtId");
    String tit = request.getParameter("txtTitulo");
    String cat = request.getParameter("txtCat");
    String cont = request.getParameter("txtDesc");

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_asi_personal", "root", "");
        PreparedStatement ps = con.prepareStatement("UPDATE info_seguridad SET titulo=?, categoria=?, contenido=? WHERE id_info=?");
        ps.setString(1, tit);
        ps.setString(2, cat);
        ps.setString(3, cont);
        ps.setString(4, id);
        ps.executeUpdate();
        con.close();
        response.sendRedirect("index.jsp");
    } catch(Exception e) {
        out.print("Error al actualizar: " + e.getMessage());
    }
%>