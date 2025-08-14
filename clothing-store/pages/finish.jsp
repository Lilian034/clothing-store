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
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+TC:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/finish.css">
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">
</head>

<body>
    <div class="run">
        <marquee direction="left" height="30" scrollamount="10">Clothes to U - make clothes to close to you</marquee>
    </div>
    <div class="list">
        <div class="l">
            <div class="ctu">
                <a href="index.jsp"><img src="../assets/image/clothes to u.PNG"></a>
            </div>
            <div class="nav-title">
                <!-- 加上連結 -->
                <ul class="nav-name">
                    <li class="name"><a href="us.jsp">關於我們</a></li>
                    <li class="name"><a href="member.jsp">會員資訊</a>
                    </li>
                    <li class="name"><a href="#">所有商品</a>
                        <ul class="subname">
                            <li><a href="all.jsp">所有商品</a></li>
                            <li><a href="tops.jsp">上衣類</a></li>
                            <li><a href="bottom.jsp">下身類</a></li>
                            <li><a href="acc.jsp">配件類</a></li>
                        </ul>
                    </li>
                    <li class="name"><a href="contact.jsp">聯絡我們</a></li>
                </ul>
            </div>
        </div>

        <div class="r">
            <div class="iconall">
                <a href="register.jsp"><img src="../assets/image/person.png" class="icon"></a>
                <a href="shopping.jsp"><img src="../assets/image/car.png" class="icon"></a>
                <!--<a href="#"><img src="../assets/image/list.png" class="icon"></a>-->
                <a href="#"><img src="../assets/image/serach.png" class="icon"></a>
            </div>
        </div>
    </div>

    <hr>
    <br>
    <br>
    <div class="step">
        <img src="../assets/image/step3.png" class="stepimg">
    </div>
    <div class="finish">
        <img src="../assets/image/check.png" class="check">
        <br>
        <br>
        <h3>訂單已送出，請留意E-mail或手機簡訊通知</h3>
    </div>

    <br>
    <br>
    <!-- <div class="order">
        <p>訂單內容</p>
        <div class="order-all">
            <img src="../assets/image/acc1-1.jpg" class="order-p">
            <p>Pleasure毛帽</p>
            <p>x4</p>
            <p>NT$1,000</p>
        </div>
    </div> -->
    <br>
    <br>
    <div class="checkout">
        <button class="btn" id="checkout" onclick="location.href='all.jsp'">繼續購物</button>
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