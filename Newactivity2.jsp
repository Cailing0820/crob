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
        @import url(css/New\ activity2.css);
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
        <h1 id="pagehead">＼限時免運！消費滿700元即享免運優惠！／</h1>
        <h3>歡慶全新開幕！全館消費滿700元免運！時間有限，歡迎訂購！</h3>
        <br>
        <br>

        <img src="image/activity3.png" style="width: 80%; display: block;margin: 0  auto;  ">
        <br>
        <br>            

        <p class="textstyle" style="color: lightgrey;">〈詳細優惠資訊請參考以下說明〉</p>

        <div class="container">
            <p class="title textstyle">薑餅出桃 限時優惠</p>
            <img src="image/activity3.png" alt="活動圖片" class="promo-image">
            <div class="details">
                <ul>
                    <li>活動期間購買商品滿額就免運</li>
                    <li>活動期間：2024/12/01～2025/03/31</li>
                    <li>活動方式：只要於期限內購買任何商品即免運</li>
                </ul>
                <p class="notes textstyle">優惠注意事項</p>
                <ol>
                    <li>指定商品為全館商品，不限數量。</li>
                    <li>滿700元即可享免運優惠。</li>
                    <li>薑餅出桃保留活動變更及調整之權利如有變動請以薑餅出桃官網公告為主。</li>
                </ol>
            </div>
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