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
    <a href="./createProduct.jsp" class="btn btn-success mb-3">新增商品</a>
    <table class="table table-bordered">
        <thead>
          <tr>
            <th scope="col">ID</th>
            <th scope="col">商品名稱</th>
            <th scope="col">分類</th>
            <th scope="col">價錢</th>
            <th scope="col">庫存</th>
            <th scope="col">狀態</th>
            <th scope="col">Action</th>
          </tr>
        </thead>
        <tbody>
            <%
            Connection conn;
            PreparedStatement pst;
            ResultSet rs;
            String url = "jdbc:mysql://localhost:3306/test?serverTimezone=UTC";
            String username = "root";
            String password = "1234";
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(url, username, password);

            pst = conn.prepareStatement("select products.*, categories.category_name as category_name from products left join categories on products.category_id = categories.id order by products.id desc");
            rs = pst.executeQuery();
            while(rs.next()){
                String id = rs.getString("id");
            %>
          <tr>
            <td scope="col"><%= rs.getInt("id") %></td>
            <td scope="col"><%= rs.getString("product_name") %></td>
            <td scope="col"><%= rs.getString("category_name") %></td>
            <td scope="col"><%= rs.getInt("price") %></td>
            <td scope="col"><%= rs.getInt("qty") %></td>
            <td scope="col"><%= rs.getString("status") %></td>
            <td scope="col">
                <a href='./editProduct.jsp?id=<%= id %>' class="btn btn-primary">編輯</a>
                <a href='javascript:;' onclick='deleteProduct(`<%= id %>`)' class="btn btn-danger">刪除</a>
            </td>
          </tr>
          <% } %>
        </tbody>
      </table>
</div>

<script>
    const deleteProduct =(id)=>{
        if(confirm('確定刪除嗎?')) { 
            window.location.href = `./productController.jsp?did=` + id;
        }
    };
</script>
</body>


</html>