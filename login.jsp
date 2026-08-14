<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>會員登錄</title>
    <style>
        @import url(css/login.css);
    </style>
</head>
<body>
    <div class="login-container">
	<form action="check.jsp" method="POST">
        <img src="image/a2.png" alt="薑餅人圖案">
        <h1>會員登錄</h1>
            <input type="text" placeholder="帳號" name="account" required>
            <input type="password" placeholder="密碼" name="pwd" required>
            <button type="submit" name=b1>
                <img src="image/a1.png" alt="登錄圖" class="animated-img">
            </button>
    </form>
        <p>還沒有帳號？<a href="newlogin.jsp" style="color: #8B0000; text-decoration: none;">註冊</a></p>
    </div>
</body>
</html>
