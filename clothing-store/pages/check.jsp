<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<%
if(session.getAttribute("level") == null){
%>
<script>
    alert("請先登入!!");
    window.loaction.href = "./register.jsp"
</script>
<%
}
Connection conn;
PreparedStatement pst;
ResultSet rs;
String url = "jdbc:mysql://localhost:3306/test";
String username = "root";
String password = "1234";
Class.forName("com.mysql.jdbc.Driver");
conn = DriverManager.getConnection(url, username, password);

String accountid = (String)session.getAttribute("id");

pst = conn.prepareStatement("select * from member where id = ?");
pst.setString(1, accountid);
rs = pst.executeQuery();
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Clothes to u</title>
    <link rel="stylesheet" href="../assets/css/check.css">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+TC:wght@600&display=swap" rel="stylesheet">
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">

</head>

<body>
    
    <%@include file="./header.jsp" %>

    <hr>
    <div class="step">
        <img src="../assets/image/step2.png" class="stepimg">
    </div>
    <!--<div class="item">
        <div class="flip">
            <span class="1">合計：NT$1060</span>
        </div>
        <div class="panel">
            一化科技e-work一化科技e-wok一化科技e-work一化科技e-work
        </div>
    </div>-->
    <div class="item">
        <%
        while(rs.next()){
        %>
        <div class="customer">
            <div class="select-header">
                <h3>顧客資料</h3>
            </div>
            <div class="select-body">
                <p>顧客名稱</p>
                <input type="name" placeholder="Name" class="input" value='<%= rs.getString("name") %>' />
                <br>
                <p>電子信箱</p>
                <input type="name" placeholder="Email" class="input-email" value='<%= rs.getString("email") %>'/>
                <p>電話號碼</p>
                <input type="name" placeholder="Number" class="input" value='' />
            </div>
        </div>
        <%
        }%>
        <div class="inform">
            <div class="select-header">
                <h3>送貨資料</h3>
            </div>
            <div class="select-body">
                <p>收件人名稱</p>
                <input type="name" placeholder="Name" class="input" />
                <p>請填入收件人真實姓名，以確保順利收件</p>
                <p>收件地點</p>
                <input type="address" placeholder="Address" class="input-address" />
                <p>付款方式</p>
                <div class="pay">
                    <select>
                        <option>請選擇付款方式</option>
                        <option>信用卡支付</option>
                        <option>貨到付款</option>
                    </select>
                </div>
            </div>
        </div>
    </div>
    <div class="item1">
        <div class="next">
            <button class="btn" onclick="location.href='checkout.jsp'">下一步</button>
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
<script src="../assets/js/check.js"></script>

</html>