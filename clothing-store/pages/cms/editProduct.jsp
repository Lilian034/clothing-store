<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<%
Connection conn;
PreparedStatement pst;
ResultSet rs;
String url = "jdbc:mysql://localhost:3306/test";
String username = "root";
String password = "1234";
Class.forName("com.mysql.jdbc.Driver");
conn = DriverManager.getConnection(url, username, password);

String id = request.getParameter("id");

pst = conn.prepareStatement("select * from products where id = ?");
pst.setString(1, id);
rs = pst.executeQuery();

%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Clothes to u</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">
</head>

<body>
<%@include file="./header.jsp" %>

<div class="container p-3">
    <% 
    while(rs.next()){
    %>
    <form action="productController.jsp" method="post">
        <div class="mb-3">
          <label for="" class="form-label">商品名稱</label>
          <input type="text" class="form-control" name="product_name" value='<%= rs.getString("product_name") %>' />
        </div>
       
        <div class="mb-3">
            <label for="" class="form-label">選擇分類</label>
            <select name="category_id" id="" class="form-control">
                <%
                PreparedStatement pst2;
                ResultSet rs2;
                pst2 = conn.prepareStatement("select * from categories order by id desc");
                rs2 = pst2.executeQuery();
                while(rs2.next()){
            %>
                <option value='<%= rs2.getInt("id") %>'><%= rs2.getString("category_name") %></option>
            <% } %>
            </select>
            <a href="./createCategory.jsp" class="btn btn-success mt-2">新增分類</a>
          </div>
        <div class="mb-3">
          <label for="" class="form-label">價錢</label>
          <input type="number" class="form-control" name="price" value='<%= rs.getString("price") %>'>
        </div>
        <div class="mb-3">
            <label for="" class="form-label">庫存</label>
            <input type="number" class="form-control" name="qty" value='<%= rs.getString("qty") %>'  />
        </div>
        <div class="mb-3">
            <label for="" class="form-label">商品描述</label>
            <textarea name="description" id="" cols="30" rows="10" class="form-control"><%= rs.getString("description") %></textarea>
        </div>
        <div class="mb-3">
            <label for="" class="form-label">顯示至前台</label>
            <select name="status" id="" class="form-control">
                <option value="1" <% if(rs.getString("status").equals("1")){out.print("selected");}  %>>是</option>
                <option value="0" <% if(rs.getString("status").equals("0")){out.print("selected");}  %>>否</option>
            </select>
        </div>
        <input type="hidden" name="update" value="update" />
        <button type="submit" class="btn btn-primary" value="update">Update</button>
    </form>
    <% } %>
</div>
</body>

</html>