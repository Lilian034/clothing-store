<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="../assets/css/tops.css">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+TC:wght@600&display=swap" rel="stylesheet">
    <title>Clothes to u</title>
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">
</head>

<body>
    <%@include file="./header.jsp" %>

    <hr>
    <br>
    <div class="title1">
        <div class="icon1">
            <img src="../assets/image/shirt.png" class="img">
        </div>
        <div class="text">
            <p>上衣類</p>
            <p>Tops</p>
        </div>
    </div>

    <div class="photo">
        <div class="photo1">
            <a href="#"><img src="../assets/image/top1.jpg" class="p"></a>
            <p>慵懶日常條紋毛衣</p>
            <p>$450</p>
        </div>
        <div class="photo2">
            <a href="#"><img src="../assets/image/top2.jpg" class="p"></a>
            <p>短版緊身上衣</p>
            <p>$300</p>
        </div>
        <div class="photo3">
            <a href="#"><img src="../assets/image/top3.jpg" class="p"></a>
            <p>燕麥拿鐵捲捲毛衣</p>
            <p>$550</p>
        </div>
    </div>

    <div class="photo">
        <div class="photo1">
            <a href="#"><img src="../assets/image/top4.jpg" class="p"></a>
            <p>水貂毛外套</p>
            <p>$700</p>
        </div>
        <div class="photo2">
            <a href="#"><img src="../assets/image/top5.jpg" class="p"></a>
            <p>柔軟舒服針織背心</p>
            <p>$350</p>
        </div>
        <div class="photo3">
            <a href="#"><img src="../assets/image/top6.jpg" class="p"></a>
            <p>胸前綁繩針織長袖</p>
            <p>$300</p>
        </div>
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