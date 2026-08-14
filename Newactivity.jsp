<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 
<%@ include file="account_check.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New activity</title>
    <style>
        @import url(css/New_activity.css);
        @import url(css/up_and_down.css);
    </style>
</head>
<body>
    <header>
        <!-- Logo -->
        <a href="index.jsp" class="logo">
            <img src="image/logo.png" alt="Logo">
        </a>

        <!-- 主選單 -->
        <div class="menu">
            <div class="menu-item"><a href="Newactivity.jsp">最新活動</a></div>
            <div class="menu-item"><a href="All_products.jsp">所有商品</a></div>
            <div class="menu-item">
                <a href="#">常見問題</a>
                <div class="dropdown">
                    <a href="FAQ.jsp">常見問題</a>
                    <a href="vip.jsp">會員制度</a>
                </div>
            </div>
            <div class="menu-item"><a href="aboutUs.jsp">關於我們</a></div>
        </div>

        <!-- 圖標區 -->
        <div class="icons">
            <a href="account.jsp" class="mdi--account"></a>
            <a href="cart.jsp" class="tabler--shopping-cart"></a>
        </div>
    </header>

        <!-- 跑馬燈容器 -->
        <div class="marquee-container">
            <div class="marquee-content">
                歡迎光臨我們的店鋪！最新聖誕節活動正在進行中，快來參加吧！🎄 聖誕限定，溫暖上市！
                特別推出聖誕節限量口味，包括胡椒雪餅、棒棒糖、以及融化在口中的提拉米蘇口味餅乾，搭配可愛包裝，是送禮或分享的最佳選擇！限時供應，錯過要等一年！
            </div>
        </div>

    <main>
        <h1 id="pagehead">＼最新活動／</h1>
        <br>
        <br>
        <div>
            <a href="Newactivity1.jsp"><img src="image/activity1.png" style="width: 80%; display: block;margin: 0 auto; "></a>
            <h3>聖誕節限定商品最新推出</h3>
            <p>活動期限：2024/12/01～售完為止</p>
            <br>
            <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
            <br>
            <a href="vip.jsp"><img src="image/activity2.png" style="width: 80%; display: block;margin: 0 auto; "></a>
            <h3>加入薑餅村會員吧！特殊款餅乾值得您擁有</h3>
            <p>活動期限：永久</p>
            <br>
            <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0 ; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
            <br>
            <a href="Newactivity2.jsp"><img src="image/activity3.png" style="width: 80%; display: block;margin: 0 auto; "></a>
            <h3>限時免運！消費滿700元即享免運優惠！</h3>
            <p>活動期限：2024/12/01～2025/03/31</p>
            <br>
            <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
            <br>
        </div>
        <h1 style="margin: 50px 20% 0 20% ;">＼最新公告／</h1>
        <br>
        <br>
        <div>
            <img src="image/activity4.png" style="width: 80%; display: block;margin: 0 auto; ">
            <h3>春節出貨通知</h3>
            <p>公告時間：2020/12/29</p>
            <br>
            <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0 ; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
            <br>
        </div>
                

    </main>

    <footer style="margin: 0;">
        <br>
        <a href="#pagehead">回頁首</a>
        <br>
        <div class="hello">
            <p style="color: white; font-size: 15px;">品牌名稱｜薑餅出桃股份有限公司&nbsp;&nbsp;統編991016</p>
            <p style="color: white; font-size: 15px;">客服專線：0920201119&nbsp;&nbsp;時間00:00～23:59</p>
        </div>
        <div class="hello">
            <p style="color: white; font-size: 15px;">地址：薑餅區聖誕市糖霜路新手巷3號</p>
            <p style="color: white; font-size: 15px;">客服信箱：cookierun@gmail.com&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
        </div>
    </footer>

    
</body>
</html>