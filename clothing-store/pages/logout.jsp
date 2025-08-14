<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>


<%

session.setAttribute("account", "");
session.setAttribute("id", "");
session.setAttribute("level", "");
session.setAttribute("name", "");


%>

<script>
    alert('登出成功!')
    window.location.href="./"
</script>