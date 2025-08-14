<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<% 
String pid = request.getParameter("id");
String key = "demo" + pid;
String num = request.getParameter("num");
String name = request.getParameter("name");
String price = request.getParameter("price");
Boolean isset = false;
Cookie[] cookies = request.getCookies();
if(cookies != null){
    for (Cookie cookie : cookies) {
        if(key.equals(cookie.getName())){
            Cookie setCar = new Cookie(key, String.valueOf(Integer.parseInt(cookie.getValue()) + Integer.parseInt(num)));

            setCar.setMaxAge(24 * 60 * 60);
            response.addCookie(setCar);

            isset = true;
        }
    }
}
if(!isset){
    out.print("不存在");

    Cookie setCar = new Cookie(key, num);

    setCar.setMaxAge(24 * 60 * 60);
    response.addCookie(setCar);


}


%>
<script>
    alert("加入成功!")
    window.location.href = "acc1.jsp?id=<%= pid %>"
</script>

