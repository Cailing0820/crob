<%@ page import="javax.servlet.http.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
session.removeAttribute("account");
Cookie[] cookies = request.getCookies();
if (cookies != null) {
    for (Cookie cookie : cookies) {
        if ("accountCheck".equals(cookie.getName())) {
            cookie.setMaxAge(0); 
            response.addCookie(cookie);
        }
    }
}

out.println("<script>");
out.println("alert('會員成功登出！');");
out.println("window.location.href='login.jsp';");
out.println("</script>");
%>