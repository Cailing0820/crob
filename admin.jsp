<%@page contentType="text/html; charset=UTF-8" language="java" import="java.sql.*"%>
<%@ include file="admin_check.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>優惠券發放</title>
    <style>
    body {
            font-family: Tahoma, Arial, sans-serif;
            font-size: 18px; 
            color: #624931;
        }
    .btn {
            padding: 8px 15px;
            background-color: #4CAF50;
            color: white;
            border: none;
            text-decoration: none;
            cursor: pointer;
            border-radius: 4px;
            margin: 5px;
            font-size: 22px;
        }
    </style>
</head>
<body>
    <h2>管理者優惠券發放</h2>
        <!-- 回商店首頁按鈕 -->
    <a href="index.jsp"><button type="button" class="btn">回商店首頁</button></a>
        <!-- 回管理後臺首頁按鈕 -->
    <a href="admin_home.jsp"><button type="button" class="btn">回管理後臺首頁</button></a>
    <!-- 商品管理按鈕 -->
    <a href="ProductManagement.jsp" class="btn">商品管理</a>
    <!-- 管理訂單按鈕 -->
    <a href="admin_order.jsp" class="btn">管理訂單</a>
        <!-- 登出按鈕 -->
    <a href="admin_logout.jsp">登出</a>
    <form action="issue_coupon.jsp" method="post">
        優惠碼：<input type="text" name="coupon_id" required><br>
        發放數量：<input type="number" name="dist_amount" required><br>
        發放給帳號（可選）(輸入帳號ID)：<input type="text" name="id"><br>
        <input type="submit" value="發放優惠券">
    </form>
</body>
</html>
