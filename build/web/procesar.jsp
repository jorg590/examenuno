<%-- 
    Document   : procesar
    Created on : 10/03/2026, 10:08:43 AM
    Author     : abrah
--%>

<%@page import="java.sql.*"%>
<%@page import="java.time.LocalDate"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Captura de datos del formulario
    String tit = request.getParameter("titulo");
    String cat = request.getParameter("categoria");
    String cont = request.getParameter("contenido");
    Date fechaActual = Date.valueOf(LocalDate.now());

    // Configuración JDBC
    String url = "jdbc:mysql://localhost:3306/db_asi_personal?useSSL=false&serverTimezone=UTC";
    String user = "root";
    String pass = "";

    try {
        Class.forName("com.mysql.jdbc.Driver"); // Driver Moderno
        Connection con = DriverManager.getConnection(url, user, pass);
        
        String sql = "INSERT INTO info_seguridad (titulo, categoria, contenido, fecha_publicacion) VALUES (?,?,?,?)";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, tit);
        ps.setString(2, cat);
        ps.setString(3, cont);
        ps.setDate(4, fechaActual);
        
        ps.executeUpdate();
        con.close();
        
        // Redirección al index para ver el nuevo registro
        response.sendRedirect("index.jsp");
        
    } catch(Exception e) {
        out.println("<html><body><h3>Error en el proceso de alta:</h3><p>" + e.getMessage() + "</p>");
        out.println("<a href='index.jsp'>Volver al formulario</a></body></html>");
    }
%>
