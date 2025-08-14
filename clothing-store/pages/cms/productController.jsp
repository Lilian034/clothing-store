<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>

<%
Connection conn;
PreparedStatement pst;
ResultSet rs;
String url = "jdbc:mysql://localhost:3306/test?serverTimezone=UTC";
String username = "root";
String password = "1234";
Class.forName("com.mysql.jdbc.Driver");
conn = DriverManager.getConnection(url, username, password);

if(request.getParameter("create")!= null ){

    String product_name = new String(request.getParameter("product_name").getBytes("ISO-8859-1"),"utf-8");
    String category_id = request.getParameter("category_id");
    String price = request.getParameter("price");
    String qty = request.getParameter("qty");
    String description = new String(request.getParameter("description").getBytes("ISO-8859-1"),"utf-8");
    String status = request.getParameter("status");
    
    pst = conn.prepareStatement("insert into products (product_name, category_id, price, qty, description, status) values (?,?,?,?,?,?)");
    pst.setString(1, product_name);
    pst.setString(2, category_id);
    pst.setString(3, price);
    pst.setString(4, qty);
    pst.setString(5, description);
    pst.setString(6, status);
    pst.executeUpdate();

    %>
    <script>
        alert('新增成功!!!');
        window.location.href = "./index.jsp";
    </script>
    <%
}


if(request.getParameter("did")!= null){
    

    String did = request.getParameter("did");

    pst = conn.prepareStatement("delete from products where id=?");
    pst.setString(1, did);
   
    pst.executeUpdate();
    %>
    <script>
        alert('刪除成功!!!');
        window.location.href = "./index.jsp";
    </script>
    <%
}


if(request.getParameter("update")!= null){
    String product_name = new String(request.getParameter("product_name").getBytes("ISO-8859-1"),"utf-8");
    String category_id = request.getParameter("category_id");
    String price = request.getParameter("price");
    String qty = request.getParameter("qty");
    String description = new String(request.getParameter("description").getBytes("ISO-8859-1"),"utf-8");
    String status = request.getParameter("status");
    
    pst = conn.prepareStatement("update products set product_name=?, category_id=?, price=?, qty=?,description=?, status=?");
    pst.setString(1, product_name);
    pst.setString(2, category_id);
    pst.setString(3, price);
    pst.setString(4, qty);
    pst.setString(5, description);
    pst.setString(6, status);
    pst.executeUpdate();
    %>
    <script>
        alert('編輯成功!!!');
        window.location.href = "./index.jsp";
    </script>
    <%
}

%>