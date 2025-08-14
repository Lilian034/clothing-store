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
    <form action="productCategoryController.jsp" method="post">
        <div class="mb-3">
          <label for="" class="form-label">商品分類名稱</label>
          <input type="text" class="form-control" name="category_name" />
        </div>
        <input type="hidden" value="create" name="submit" />
        <button type="submit" class="btn btn-primary">Submit</button>
    </form>
</div>
</body>

</html>