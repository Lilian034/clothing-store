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

Cookie[] cookies = request.getCookies();
if(cookies != null){
    PreparedStatement pst2;       
    ResultSet rs2;

    String newqty ;
    String pid;
    for (Cookie cookie : cookies) {
        if(cookie.getName().contains("demo")){
            pid = cookie.getName().replace("demo", "");
            
            pst2 = conn.prepareStatement("update products set qty = qty-"+ Integer.parseInt(cookie.getValue()) +" where id = ?");
            pst2.setString(1, pid);
            int rowsAffected = pst2.executeUpdate();
            if (rowsAffected > 0) {
                out.println("更新成功");
                cookie.setMaxAge(0);
                response.addCookie(cookie);
                %>
                <script>
                    alert("購買成功!");
                    window.location.href = "finish.jsp"
                </script>
                <%
            } else {
                out.println("更新失败");
                %>
                <script>
                    alert("500!購買失敗!伺服器錯誤");
                    window.loaction.href = "shopping.jsp"
                </script>
                <%
            }
    
        }
        
    }

}

%>
