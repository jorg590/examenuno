<%-- 
    Document   : editar
    Created on : 10/03/2026, 10:30:59 AM
    Author     : abrah
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Editar Registro ASI</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">
    <h2>Modificar Información de Seguridad</h2>
    <%
        String id = request.getParameter("id");
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_asi_personal", "root", "");
            PreparedStatement ps = con.prepareStatement("SELECT * FROM info_seguridad WHERE id_info = ?");
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
    %>
    <form action="actualizar.jsp" method="POST" class="card card-body shadow">
        <input type="hidden" name="txtId" value="<%= rs.getInt("id_info") %>">
        
        <label>Título:</label>
        <input type="text" name="txtTitulo" value="<%= rs.getString("titulo") %>" class="form-control mb-3">
        
        <label>Categoría:</label>
        <select name="txtCat" class="form-select mb-3">
            <option <%= rs.getString("categoria").equals("Legislacion") ? "selected" : "" %>>Legislacion</option>
            <option <%= rs.getString("categoria").equals("Tip Tecnico") ? "selected" : "" %>>Tip Tecnico</option>
            <option <%= rs.getString("categoria").equals("Consejo") ? "selected" : "" %>>Consejo</option>
        </select>
        
        <label>Contenido:</label>
        <textarea name="txtDesc" class="form-control mb-3" rows="4"><%= rs.getString("contenido") %></textarea>
        
        <button type="submit" class="btn btn-primary">Actualizar Cambios</button>
        <a href="index.jsp" class="btn btn-secondary">Cancelar</a>
    </form>
    <%
            }
            con.close();
        } catch(Exception e) { out.print(e.getMessage()); }
    %>
</body>
</html>
