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
    <link rel="stylesheet" type="text/css" href="../assets/slick/slick/slick-theme.css" />
    <link rel="stylesheet" type="text/css" href="../assets/slick/slick/slick.css" />
    <link rel="stylesheet" type="text/css" href="slick/slick-theme.css" />
    <link rel="stylesheet" href="../assets/css/index.css">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+TC:wght@600&display=swap" rel="stylesheet">
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">
</head>

<body>
    <%@include file="./header.jsp" %>


    <hr>

    <br>
    <br>
    <div class="slideshow-container">
        <div class="singleSlide fade" style="display: none;">
            <a href="acc.jsp"><img src="../assets/image/main3.jpg"></a>
        </div>

        <div class="singleSlide fade" style="display: none;">
            <a href="tops.jsp"><img src="../assets/image/main1.jpg"></a>
        </div>

        <div class="singleSlide fade" style="display: none;">
            <a href="bottom.jsp"><img src="../assets/image/main2.jpg"></a>
        </div>

        <button class="prev" onclick="plusSlides(-1)">❮</button>
        <button class="next" onclick="plusSlides(1)">❯</button>
    </div>

    <hr>
    <br>
    <div class="hottitle">
        <div class="title-c">熱銷商品</div>
        <div class="title-e">Hot items</div>
    </div>

    <div class="container">
        <input type="radio" name="slider" id="item-1" checked />
        <input type="radio" name="slider" id="item-2" />
        <input type="radio" name="slider" id="item-3" />
        <div class="cards">
            <label class="card" for="item-1" id="song-1">
                <img src="../assets/image/hot1.PNG" alt="song" />
                <p>Pleasure毛帽</p>
            </label>
            <label class="card" for="item-2" id="song-2">
                <img src="../assets/image/hot2.PNG" alt="song" />
                <p>挺版百褶短裙</p>
            </label>
            <label class="card" for="item-3" id="song-3">
                <img src="../assets/image/hot3.PNG" alt="song" />
                <p>燕麥拿鐵捲捲毛衣</p>
            </label>
        </div>
    </div>

    <%@include file="./footer.jsp" %>


    <script src="../assets/js/index.js"></script>
    <script type="text/javascript" src="https://code.jquery.com/jquery-1.11.0.min.js"></script>
    <script type="text/javascript" src="https://code.jquery.com/jquery-migrate-1.2.1.min.js"></script>
    <script type="text/javascript" src="../assets/slick/slick/slick.min.js"></script>

    <script>
        $("input").on("change", function () {
            $("body").toggleClass("blue");
        });
    </script>
</body>

</html>