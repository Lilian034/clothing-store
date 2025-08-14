<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Random" %>
<footer>
    <% 
    Connection conn_footer;
    String urlfooter = "jdbc:mysql://localhost:3306/test";
    String usernamefooter = "root";
    String passwordfooter = "1234";
    Class.forName("com.mysql.jdbc.Driver");
    conn_footer = DriverManager.getConnection(urlfooter, usernamefooter, passwordfooter);
    Random random = new Random();

    int randomNumber = random.nextInt();
    if(session.getAttribute("token") == null || session.getAttribute("token")==""){
        PreparedStatement pst_count;
        ResultSet rs_count;

        pst_count = conn_footer.prepareStatement("update count set num = num +1");
        pst_count.executeUpdate();
        session.setAttribute("token", randomNumber);
    }

    PreparedStatement pst_show;
    ResultSet rs_show;
    pst_show = conn_footer.prepareStatement("select * from count where id = 1");
    rs_show = pst_show.executeQuery();
%>
    <div class="last_title">
        <p>Clothes to U</p>
        <%
        while(rs_show.next()){
        %>
        <p>訪客人數: <%= rs_show.getInt("num") %></p>
        <% } %>
    </div>
    <div class="footer_hr">
        <hr>
    </div>
    <div class="last">
        <a href="us.jsp">關於我們</a>
        <a href="all.jsp">所有商品</a>
        <a href="contact.jsp">聯絡我們</a>
    </div>
</footer>
