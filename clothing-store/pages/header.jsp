<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>

<%
Connection hconn;
PreparedStatement hpst;
ResultSet hrs;
String hurl = "jdbc:mysql://localhost:3306/test?serverTimezone=UTC";
String husername = "root";
String hpassword = "1234";
Class.forName("com.mysql.jdbc.Driver");
hconn = DriverManager.getConnection(hurl, husername, hpassword);



%>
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
                        <%
                        hpst = hconn.prepareStatement("select * from categories order by id asc");
                        hrs = hpst.executeQuery();
                        while(hrs.next()){
                        %>
                        <li><a href='all.jsp?category_id=<%= hrs.getString("id") %>'><%= hrs.getString("category_name") %></a></li>
                        <% } %>
                    </ul>
                </li>
                <li class="name"><a href="contact.jsp">聯絡我們</a></li>
                <% 
                if(session.getAttribute("level") != null && session.getAttribute("level").equals(9)){
                %>
                <li class="name"><a href="./cms/">後台</a></li>
                <% } %>
            </ul>
        </div>
    </div>

    <div class="r">
        <div class="iconall">
            <%
            String sid = (String) session.getAttribute("id");
            if(session.getAttribute("account") != "" && session.getAttribute("account") != null){
            %>
            <p>哈囉~<%= (String) session.getAttribute("account") %></p>
            <a href="logout.jsp">登出</a>
            <%
            }else{
            %>
            <a href="register.jsp"><img src="../assets/image/person.png" class="icon"></a>
            
            <% } %>
            <a href="shopping.jsp"><img src="../assets/image/car.png" class="icon"></a>
            <!--<a href="#"><img src="../assets/image/list.png" class="icon"></a>-->
            <a href="#"><img src="../assets/image/serach.png" class="icon"></a>
        </div>
    </div>
</div>