package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class index_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"es\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <title>ASI Security Hub</title>\n");
      out.write("    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css\" rel=\"stylesheet\">\n");
      out.write("</head>\n");
      out.write("<body class=\"bg-light\">\n");
      out.write("    <div class=\"container py-5\">\n");
      out.write("        <h1 class=\"text-center mb-5 text-dark\">Plataforma Digital</h1>\n");
      out.write("        \n");
      out.write("        <div class=\"row g-4\">\n");
      out.write("            <div class=\"col-lg-4\">\n");
      out.write("                <div class=\"card shadow border-0\">\n");
      out.write("                    <div class=\"card-header bg-dark text-white text-center\">\n");
      out.write("                        <h5 class=\"mb-0\">Registrar Información</h5>\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"card-body\">\n");
      out.write("                        <form action=\"procesar.jsp\" method=\"POST\">\n");
      out.write("                            <div class=\"mb-3\">\n");
      out.write("                                <label class=\"form-label\">Título</label>\n");
      out.write("                                <input type=\"text\" name=\"titulo\" class=\"form-control\" placeholder=\"Ej: Ley de Datos Personales\" required>\n");
      out.write("                            </div>\n");
      out.write("                            <div class=\"mb-3\">\n");
      out.write("                                <label class=\"form-label\">Categoría</label>\n");
      out.write("                                <select name=\"categoria\" class=\"form-select\">\n");
      out.write("                                    <option value=\"Legislacion\">Legislación</option>\n");
      out.write("                                    <option value=\"Tip Tecnico\">Tip Técnico</option>\n");
      out.write("                                    <option value=\"Seguridad Personal\">Seguridad Personal</option>\n");
      out.write("                                </select>\n");
      out.write("                            </div>\n");
      out.write("                            <div class=\"mb-3\">\n");
      out.write("                                <label class=\"form-label\">Contenido Técnico</label>\n");
      out.write("                                <textarea name=\"contenido\" class=\"form-control\" rows=\"4\" required></textarea>\n");
      out.write("                            </div>\n");
      out.write("                            <button type=\"submit\" class=\"btn btn-primary w-100\">Guardar en Base de Datos</button>\n");
      out.write("                        </form>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <div class=\"col-lg-8\">\n");
      out.write("                <div class=\"card shadow border-0\">\n");
      out.write("                    <div class=\"card-header bg-secondary text-white\">\n");
      out.write("                        <h5 class=\"mb-0\">Consultas de Seguridad</h5>\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"card-body table-responsive\">\n");
      out.write("                        <table class=\"table table-hover align-middle\">\n");
      out.write("                            <thead class=\"table-light\">\n");
      out.write("                                <tr>\n");
      out.write("                                    <th>ID</th>\n");
      out.write("                                    <th>Título</th>\n");
      out.write("                                    <th>Categoría</th>\n");
      out.write("                                    <th>Descripción</th>\n");
      out.write("                                    <th>Fecha</th>\n");
      out.write("                                </tr>\n");
      out.write("                            </thead>\n");
      out.write("                          <tbody>\n");
      out.write("    ");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_asi_personal?useSSL=false", "root", "");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM info_seguridad ORDER BY id_info DESC");
            while(rs.next()){
    
      out.write("\n");
      out.write("    <tr>\n");
      out.write("        <td>");
      out.print( rs.getInt("id_info") );
      out.write("</td>\n");
      out.write("        <td><strong>");
      out.print( rs.getString("titulo") );
      out.write("</strong></td>\n");
      out.write("        <td><span class=\"badge bg-info text-dark\">");
      out.print( rs.getString("categoria") );
      out.write("</span></td>\n");
      out.write("        <td>");
      out.print( rs.getString("contenido") );
      out.write("</td>\n");
      out.write("        <td>");
      out.print( rs.getDate("fecha_publicacion") );
      out.write("</td>\n");
      out.write("        <td>\n");
      out.write("            <a href=\"editar.jsp?id=");
      out.print( rs.getInt("id_info") );
      out.write("\" class=\"btn btn-warning btn-sm\">Editar</a>\n");
      out.write("            \n");
      out.write("            <a href=\"eliminar.jsp?id=");
      out.print( rs.getInt("id_info") );
      out.write("\" class=\"btn btn-danger btn-sm\" onclick=\"return confirm('¿Seguro que desea eliminar?')\">Borrar</a>\n");
      out.write("        </td>\n");
      out.write("    </tr>\n");
      out.write("    ");

            }
            con.close();
        } catch(Exception e) {
            out.print("Error: " + e.getMessage());
        }
    
      out.write("\n");
      out.write("</tbody>\n");
      out.write("                        </table>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("</body>\n");
      out.write("</html>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
