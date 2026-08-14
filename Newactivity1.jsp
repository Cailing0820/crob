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
        @import url(css/New\ activity1.css);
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
        <h1 id="pagehead">＼聖誕節限定商品最新推出／</h1>
        <h3>聖誕老公公、麋鹿化身為薑餅人啦！薑餅出桃推出6款聖誕限定商品，陪你一起甜蜜迎接寒冷的聖誕節</h3>
        <br>
        <br>
        <div>
            <img src="image/activity1.png" style="width: 80%; display: block;margin: 0  auto;  ">
            <br>
            <br>            
            <p class="textstyle">薑餅出桃迎聖誕，推出高達6款應景的薑餅人，包括兩款以麋鹿為原型的史多倫麵包餅乾、提拉米蘇餅乾，和變成聖誕老公公的甜糕飲餅乾及多款造型餅乾，還有最適合用來傳遞心意的「薑餅村聖誕禮盒」 ，12月1日起限量販售。</p>
            <br>
            <br>
        </div>
        <div>
            <img src="image/activity1_1.png" style="width: 50%; display: block;margin: 0  auto;  ">         
            <p class="textstyle">戴上鹿角帽的魯道夫們</p>
            <p class="textstyle" style="color: #a76e46;">史多倫麵包餅乾</p>
            <br>
            <br>
            <img src="image/activity1_2.png" style="width: 50%; display: block;margin: 0  auto;  ">
            <p class="textstyle" style="color: #a76e46;">提拉米蘇餅乾</p>
            <p class="textstyle">正在照亮前往你家的路哦～</p>
            <br>
            <br>
            <img src="image/activity1_3.png" style="width: 50%; display: block;margin: 0  auto;  ">
            <br>
            <br>
            <img src="image/activity1_4.png" style="width: 50%; display: block;margin: 0  auto;  ">
            <br>
            <br>
            <img src="image/activity1_5.png" style="width: 50%; display: block;margin: 0  auto;  ">
            <p  class="textstyle" style="margin-left: 25%; margin-right: 25%;">
                熱愛佈置的 <span style="color: #a76e46;">胡椒雪球餅乾</span> 正在用 
                <span style="color: #a76e46;">布丁餅乾</span> 和 
                <span style="color: #a76e46;">棒棒糖餅乾</span> 為你打造充滿聖誕氣息的家～
            </p>
            <br>
            <br>
            <img src="image/activity1_6.png" style="width: 50%; display: block;margin: 0  auto;  ">
            <p class="textstyle" style="margin-left: 25%; margin-right: 25%;">
                最後聖誕老公公～ <span style="color: #a76e46;">甜蛋飲餅乾</span> 來送禮物啦～ 
            </p>
            <br>
            <h3>今年的聖誕節，就讓薑餅人陪你熱鬧過節！</h3>
            <br>
            <br>
        </div>

        <p class="textstyle" style="color: lightgrey;">〈詳細優惠資訊請參考以下說明〉</p>

        <div class="container">
            <p class="title textstyle">薑餅出桃 限時優惠</p>
            <img src="image/activity1_7.png" alt="活動圖片" class="promo-image">
            <div class="details">
                <ul>
                    <li>消費聖誕節限定款商品滿200元即贈限量卡片</li>
                    <li>活動期間：2024/12/01～送完為止</li>
                    <li>活動方式：只要於期限內購買任何聖誕節限定款商品就隨機贈送卡片（請參考圖片）</li>
                </ul>
                <p class="textstyle notes">優惠注意事項</p>
                <ol>
                    <li>指定商品為「史多倫麵包餅乾」、「提拉米蘇餅乾」、「胡椒雪球餅乾」、「布丁餅乾」、「棒棒糖餅乾」、「甜蛋飲餅乾」，共六款。</li>
                    <li>滿200元即可獲贈一張，卡片為隨機贈送，有累贈，贈完為止。</li>
                    <li>商品種類數量以實際可販售情形為準，售完為止。薑餅出桃保留活動變更及調整之權利如有變動請以薑餅出桃官網公告為主。</li>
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