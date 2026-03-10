<%-- 
    Document   : eliminar
    Created on : 10/03/2026, 10:30:15 AM
    Author     : abrah
--%>

<%@page import="java.sql.*"%>
<%
    String id = request.getParameter("id");
    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_asi_personal", "root", "");
        PreparedStatement ps = con.prepareStatement("DELETE FROM info_seguridad WHERE id_info = ?");
        ps.setString(1, id);
        ps.executeUpdate();
        con.close();
        response.sendRedirect("index.jsp");
    } catch(Exception e) {
        out.print("Error al eliminar: " + e.getMessage());
    }
%>
