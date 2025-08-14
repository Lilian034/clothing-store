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

pst = conn.prepareStatement("select * from products where status = 1");
rs = pst.executeQuery();
out.print(rs.next());

Cookie[] cookies = request.getCookies();
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Clothes to u</title>
    <script src="../assets/shopping.js"></script>
    <link rel="stylesheet" href="../assets/css/shopping.css">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+TC:wght@600&display=swap" rel="stylesheet">
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">
</head>

<body>
    <!--導覽列開始-->
    
    <%@include file="./header.jsp" %>

    <hr>
    <!--導覽列結束-->
    <div class="step">
        <img src="../assets/image/step1.png" class="stepimg">
    </div>
    <div id="app">
        <div class="container">
            <div class="item_header">
                <div class="item_detail">商品</div>
                <div class="price">單價</div>
                <div class="count">數量</div>
                <div class="amount">總計</div>
                <div class="operate"></div>
            </div>
            <div class="item_container">
                <%
                int total_price = 0;
                if(cookies != null){
                    PreparedStatement pst2;       
                    ResultSet rs2;
                    String pid = "1234";
                    for (Cookie cookie : cookies) {
                        if(cookie.getName().contains("demo")){
                            pid = cookie.getName().replace("demo", "");
                            pst2 = conn.prepareStatement("select * from products where id = ?");
                            pst2.setString(1, pid);
                            rs2 = pst2.executeQuery();
                            while(rs2.next()){
                %>
                <div class="item_header item_body">
                    <div class="item_detail">
                        <img src="../assets/image/acc1-1.jpg" alt="">
                        <div class="name"><%= rs2.getString("product_name") %></div>
                    </div>

                    <div class="price"><span>NT$</span> <%= rs2.getString("price") %></div>
                    <div class="num">
                        <!-- <input type="button" value="-" class="item_button" onclick="minus()"> -->
                        <input type="text" value='<%= cookie.getValue() %>' class="item_num">
                        <!-- <input type="button" value="+" class="item_button" onclick="add()"> -->
                    </div>
                    <%
                    total_price = total_price + Integer.parseInt(rs2.getString("price")) * Integer.parseInt(cookie.getValue());
                    %>
                    <div class="amount">NT$ <%= String.valueOf(Integer.parseInt(rs2.getString("price")) * Integer.parseInt(cookie.getValue())) %></div>
                    <div class="operate">
                        <a href='./deleteCar.jsp?id=<%= pid %>' class="delete">刪除</a>
                    </div>
                </div>
                <% } } } } %>
            </div>


        </div>
    </div>
    <br>
    <div class="hrcontainer">
        <hr class="line">
    </div>
    <br>
    <div class="total">
        <div class="item">
            <div class="price1">
                <p>小計：</p><br>
                <p>運費：</p>
            </div>
            <div class="price2">
                <p>NT$ <%= total_price %></p><br>
                <p>NT$ 60</p>
            </div>
        </div>
    </div>
    <br>
    <div class="hrcontainer1">
        <hr class="line1">
    </div>
    <br>
    <div class="total">
        <div class="item">
            <div class="price1">
                <p>合計：<%= total_price + 60 %> </p>
            </div>
        </div>
    </div>
    <br>
    <div class="checkout">
        <button class="btn" id="checkout" onclick="location.href='check.jsp'">前往結賬</button>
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
<script src="../assets/js/shopping.js"></script>

</html>