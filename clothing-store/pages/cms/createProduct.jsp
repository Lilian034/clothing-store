<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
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
    <form action="productController.jsp" method="post">
        <div class="mb-3">
          <label for="" class="form-label">商品名稱</label>
          <input type="text" class="form-control" name="product_name" />
        </div>
       
        <div class="mb-3">
            <label for="" class="form-label">選擇分類</label>
            <select name="category_id" id="" class="form-control">
                <%
                Connection conn;
                PreparedStatement pst;
                ResultSet rs;
                String url = "jdbc:mysql://localhost:3306/test?serverTimezone=UTC";
                String username = "root";
                String password = "1234";
                Class.forName("com.mysql.jdbc.Driver");
                conn = DriverManager.getConnection(url, username, password);

                pst = conn.prepareStatement("select * from categories order by id desc");
                rs = pst.executeQuery();
                while(rs.next()){
            %>
                <option value='<%= rs.getInt("id") %>'><%= rs.getString("category_name") %></option>
            <% } %>
            </select>
            <a href="./createCategory.jsp" class="btn btn-success mt-2">新增分類</a>
          </div>
        <div class="mb-3">
          <label for="" class="form-label">價錢</label>
          <input type="number" class="form-control" name="price">
        </div>
        <div class="mb-3">
            <label for="" class="form-label">庫存</label>
            <input type="number" class="form-control" name="qty" value="100" />
        </div>
        <div class="mb-3">
            <label for="" class="form-label">商品描述</label>
            <textarea name="description" id="" cols="30" rows="10" class="form-control"></textarea>
        </div>
        <div class="mb-3">
            <label for="" class="form-label">顯示至前台</label>
            <select name="status" id="" class="form-control">
                <option value="1" selected>是</option>
                <option value="0">否</option>
            </select>
        </div>
        <input type="hidden" name="create" value="create" />
        <button type="submit" class="btn btn-primary" value="create">Submit</button>
    </form>
</div>
</body>

</html>