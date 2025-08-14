<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>

<%
Connection conn;
PreparedStatement pst;
ResultSet rs;
String url = "jdbc:mysql://localhost:3306/test?serverTimezone=UTC";
String username = "root";
String password = "1234";
Class.forName("com.mysql.jdbc.Driver");
conn = DriverManager.getConnection(url, username, password);


if(request.getParameter("register")!=null){
    String account = request.getParameter("account");
    String email = request.getParameter("email");
    String address = new String(request.getParameter("address").getBytes("ISO-8859-1"),"utf-8");
    String pwd = request.getParameter("password");
    String bd = request.getParameter("birthday");
    String name = new String(request.getParameter("name").getBytes("ISO-8859-1"),"utf-8");
    int level = 1;
    pst = conn.prepareStatement("insert into member (username, password, level, birthday, address, email, name) values (?,?,?,?,?,?,?)");
    pst.setString(1, account);
    pst.setString(2, pwd);
    pst.setInt(3, level);
    pst.setString(4, bd);
    pst.setString(5, address);
    pst.setString(6, email);
    pst.setString(7, name);
    pst.executeUpdate();

    
    %>
    <script>
        alert('註冊成功，請前往登入頁登入!!!');
        window.location.href="./register.jsp"
    </script>


<%  
}


if(request.getParameter("login")!=null){
    String account = request.getParameter("account");
    String pwd = request.getParameter("password");

    
    int count = 0;
    
    pst = conn.prepareStatement("select * from member where username = ? AND password= ?");
    pst.setString(1, account);
    pst.setString(2, pwd);
    rs = pst.executeQuery();
    String login_name = "1234";
    int level = 0;
    String login_account = "1234";
    String login_id = "1234";
    while(rs.next()){
        count++;
        login_account =  rs.getString("username");
        login_name =  rs.getString("name");
        level =  rs.getInt("level");
        login_id =  rs.getString("id");
    }
    if(count > 0){
        session.setAttribute("account", login_account);
        session.setAttribute("id", login_id);
        session.setAttribute("level", level);
        session.setAttribute("name", login_name);
        %>
    
        <script>
            alert("登入成功!!!");
            window.location.href="./"
        </script>
        <%
    }else{
        
        %>
    
        <script>
            alert("登入失敗，帳號或密碼錯誤!!!");
            window.location.href="./register.jsp"
        </script>
        <%
    }

}


%>