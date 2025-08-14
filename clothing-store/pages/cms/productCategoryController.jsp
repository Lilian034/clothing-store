<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>

<%

if(request.getParameter("submit")!= null && request.getParameter("submit")!= "create"){
    Connection conn;
    PreparedStatement pst;
    ResultSet rs;
    String url = "jdbc:mysql://localhost:3306/test?serverTimezone=UTC";
    String username = "root";
    String password = "1234";
    Class.forName("com.mysql.jdbc.Driver");
    conn = DriverManager.getConnection(url, username, password);

    String category_name = new String(request.getParameter("category_name").getBytes("ISO-8859-1"),"utf-8");
    pst = conn.prepareStatement("insert into categories (category_name) values (?)");
    pst.setString(1, category_name);
    pst.executeUpdate();
    %>
    <script>
        alert("新增成功！");
        window.location.href = "./createProduct.jsp";
    </script>
    <%
}

%>