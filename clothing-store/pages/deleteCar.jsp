<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>

<%
String id = request.getParameter("id");
Cookie deleteCookie = new Cookie("demo"+id, "");
deleteCookie.setMaxAge(0);

// 将新的Cookie添加到响应中，覆盖原有Cookie
response.addCookie(deleteCookie);

%>

<script>
    alert("刪除成功!")
    window.location.href = "shopping.jsp"
</script>