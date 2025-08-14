<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<%
Connection conn;
PreparedStatement pst;
ResultSet rs;
PreparedStatement pst_category;
ResultSet rs_category;
String url = "jdbc:mysql://localhost:3306/test?serverTimezone=UTC";
String username = "root";
String password = "1234";
Class.forName("com.mysql.jdbc.Driver");
conn = DriverManager.getConnection(url, username, password);
String categoryname = "所有商品";

if(request.getParameter("category_id") != null){
	String category_id = request.getParameter("category_id");

    pst = conn.prepareStatement("select products.*, categories.category_name as category_name from products left join categories on products.category_id = categories.id where category_id=? and status=1 and products.qty > 0 order by products.id desc");
    pst.setString(1, category_id);
    rs = pst.executeQuery();

    pst_category = conn.prepareStatement("select * from categories where id = ?");
    pst_category.setString(1, category_id);
    rs_category = pst_category.executeQuery();
    while(rs_category.next()){
        categoryname = rs_category.getString("category_name");   
    }
}else{
    String category_id = "all";
    pst = conn.prepareStatement("select products.*, categories.category_name as category_name from products left join categories on products.category_id = categories.id where status=1 and products.qty > 0 order by products.id desc");
    rs = pst.executeQuery();
}
    

%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Clothes to u</title>
    <link rel="stylesheet" href="../assets/css/all.css">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+TC:wght@600&display=swap" rel="stylesheet">
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">

</head>

<body>
    <%@include file="./header.jsp" %>
    <hr>
    <br>
    <div class="title1">
        <div class="icon1">
            <img src="../assets/image/acc.png" class="img">
        </div>
        <div class="text">
            <p><%= categoryname %></p>
            <%
            if(categoryname == "所有商品"){ 
            %>
            <p>All Products</p>
            <% } %>
        </div>
    </div>

    <br>
    <br>

    <!-- <div class="word">
        <p>|上衣類</p>
    </div> -->
    <div class="photo">
        <%
        while(rs.next()){
        %>
        <div class="photo1">
            <a href='./acc1.jsp?id=<%= rs.getString("id") %>'><img src="../assets/image/c1/<%= rs.getString("id") %>.jpg" class="p"></a>
            <p><%= rs.getString("product_name") %> | <%= rs.getString("category_name") %></p>
            <p>NT$<%= rs.getString("price") %></p>
        </div>
       <% } %>
    </div>

    <footer>
        <div class="last_title">
            <p>Clothes to U</p>
        </div>
        <hr>
        <div class="last">
            <a href="us.jsp">關於我們</a>
            <a href="all.jsp">所有商品</a>
            <a href="contact.jsp">聯絡我們</a>
        </div>
    </footer>

</body>

</html>