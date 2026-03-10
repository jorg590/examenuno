<%-- 
    Document   : index
    Created on : 10/03/2026, 10:00:26 AM
    Author     : abrah
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>ASI Security Hub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container py-5">
        <h1 class="text-center mb-5 text-dark">Plataforma Digital</h1>
        
        <div class="row g-4">
            <div class="col-lg-4">
                <div class="card shadow border-0">
                    <div class="card-header bg-dark text-white text-center">
                        <h5 class="mb-0">Registrar Información</h5>
                    </div>
                    <div class="card-body">
                        <form action="procesar.jsp" method="POST">
                            <div class="mb-3">
                                <label class="form-label">Título</label>
                                <input type="text" name="titulo" class="form-control" placeholder="Ej: Ley de Datos Personales" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Categoría</label>
                                <select name="categoria" class="form-select">
                                    <option value="Legislacion">Legislación</option>
                                    <option value="Tip Tecnico">Tip Técnico</option>
                                    <option value="Seguridad Personal">Seguridad Personal</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Contenido Técnico</label>
                                <textarea name="contenido" class="form-control" rows="4" required></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary w-100">Guardar en Base de Datos</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="card shadow border-0">
                    <div class="card-header bg-secondary text-white">
                        <h5 class="mb-0">Consultas de Seguridad</h5>
                    </div>
                    <div class="card-body table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Título</th>
                                    <th>Categoría</th>
                                    <th>Descripción</th>
                                    <th>Fecha</th>
                                </tr>
                            </thead>
                          <tbody>
    <%
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_asi_personal?useSSL=false", "root", "");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM info_seguridad ORDER BY id_info DESC");
            while(rs.next()){
    %>
    <tr>
        <td><%= rs.getInt("id_info") %></td>
        <td><strong><%= rs.getString("titulo") %></strong></td>
        <td><span class="badge bg-info text-dark"><%= rs.getString("categoria") %></span></td>
        <td><%= rs.getString("contenido") %></td>
        <td><%= rs.getDate("fecha_publicacion") %></td>
        <td>
            <a href="editar.jsp?id=<%= rs.getInt("id_info") %>" class="btn btn-warning btn-sm">Editar</a>
            
            <a href="eliminar.jsp?id=<%= rs.getInt("id_info") %>" class="btn btn-danger btn-sm" onclick="return confirm('¿Seguro que desea eliminar?')">Borrar</a>
        </td>
    </tr>
    <%
            }
            con.close();
        } catch(Exception e) {
            out.print("Error: " + e.getMessage());
        }
    %>
</tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>