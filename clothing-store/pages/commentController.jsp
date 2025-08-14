<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.TimeZone" %>'

<%
Connection conn;
PreparedStatement pst;
ResultSet rs;
String url = "jdbc:mysql://localhost:3306/test?serverTimezone=UTC";
String username = "root";
String password = "1234";
Class.forName("com.mysql.jdbc.Driver");
conn = DriverManager.getConnection(url, username, password);

if(request.getParameter("product_id")!=null){
    String name = new String(request.getParameter("name").getBytes("ISO-8859-1"),"utf-8");
    String content = new String(request.getParameter("content").getBytes("ISO-8859-1"),"utf-8");
    String score = request.getParameter("rating");
    String product_id = request.getParameter("product_id");
    int account_id = 1;
    pst = conn.prepareStatement("insert into comments (account_id, name, content, score, product_id) values (?,?,?,?,?)");
    pst.setInt(1, account_id);
    pst.setString(2, name);
    pst.setString(3, content);
    pst.setString(4, score);
    pst.setString(5, product_id);
    pst.executeUpdate();
    %>
    <script>
        alert('評論成功!!!');
        window.location.href="./acc1.jsp?id=<%= product_id %>"
    </script>


<%  
}

%>