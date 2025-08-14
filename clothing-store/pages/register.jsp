<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="../assets/css/register.css">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+TC:wght@600&display=swap" rel="stylesheet">
    <script src="register.js"></script>
    <title>Clothes to u</title>
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">

</head>

<body>
    <!--導覽列開始-->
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
    <!--導覽列結束-->

    <div class="container panel_active">
        <div class="formbox login">
            <form class="form" id="form2" action="authController.jsp" method="post">
                <div class="item">
                    <img src="../assets/image/member.png" class="img">
                    <h2 class="title">登入會員</h2>
                </div>
                <input type="text" placeholder="帳號" class="input" name="account" />
                <input type="password" placeholder="密碼" class="input" name="password" />
                <input type="hidden" name="login" value="login">
                <button class="btn">登入</button>
            </form>

        </div>
        <div class="formbox register">
            <form class="form" id="form1" action="./authController.jsp">
                <div class="input_all">
                    <div class="item">
                        <img src="../assets/image/member.png" class="img">
                        <h2 class="title">註冊會員</h2>
                    </div>
                    <input type="text" placeholder="用戶名" class="input" name="name" />
                    <input type="date" placeholder="生日" class="input" name="birthday" />
                    <input type="text" placeholder="住址" class="input" name="address" />
                    <input type="email" placeholder="郵箱" class="input" name="email" />
                    <input type="text" placeholder="帳號" class="input" name="account" />
                    <input type="password" placeholder="密碼" class="input" name="password" />
                    <input type="password" placeholder="確認密碼" class="input" name="confirm_password" />
                    <input type="hidden" name="register" value="register">
                    <button class="btn">註冊</button>
                </div>
            </form>
        </div>
        <div class="overlay_box">
            <div class="overlay">
                <div class="panel over-left">
                    <h3 class="title">已經是會員！</h3>
                    <button class="btn" id="signIn">立即登入</button>
                </div>
                <div class="panel over-right">
                    <h3 class="title">還不是會員？</h3>
                    <button class="btn" id="signUp">立即註冊</button>
                </div>
            </div>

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

    <script>
        const signInBtn = document.querySelector("#signIn")
        const signUpBtn = document.querySelector("#signUp")
        const container = document.querySelector(".container")

        signInBtn.addEventListener("click", () => { container.classList.remove("panel-active") })
        signUpBtn.addEventListener("click", () => { container.classList.add("panel-active") })

    </script>

</body>

</html>