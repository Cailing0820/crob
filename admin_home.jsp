<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="admin_check.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理後台主頁</title>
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
    <h1>親愛的管理員，歡迎來到商店管理首頁！</h1>
    
    <!-- 回商店首頁按鈕 -->
    <a href="index.jsp"><button type="button" class="btn">回商店首頁</button></a>
    <!-- 商品管理按鈕 -->
    <a href="ProductManagement.jsp" class="btn">商品管理</a>
    <!-- 管理訂單按鈕 -->
    <a href="admin_order.jsp" class="btn">管理訂單</a>
    <!-- 管理優惠券按鈕 -->
    <a href="admin.jsp" class="btn">管理優惠券</a>
        <!-- 登出按鈕 -->
    <a href="admin_logout.jsp">登出</a>
    <h3>點擊按鈕跳轉對應功能</h3>
</body>
</html>