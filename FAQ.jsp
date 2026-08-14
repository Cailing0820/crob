<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 
<%@ include file="account_check.jspf" %> 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FAQ</title>
    <style>
        @import url(css/FAQ.css);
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
        <h1 id="pagehead">＼常見問題QA／</h1>


        <h2>Q1 : 請問目前有實體店面嗎？</h2>
        <div class="QA">
            <img src="image/Q1.png">
            <div class="Ans">
                <p>目前薑餅出桃以網路銷售為主</p>
                <p>有時會參與各地區舉辦的市集活動</p>
                <p>相關的資訊都會在最新活動中公布哦～</p>
            </div>
        </div>

        <br>
        <br>
        <br>

        <h2>Q2 : 下單多久會到貨呢？</h2>
        <div class="QA">
            <img src="image/Q2.png">
            <div class="Ans">
                <p>成功下單後會收到訂單確認信</p>
                <p>收到確認信的3個工作天內（不含例假日）會寄出商品</p>
                <p>物流公司收件後2～3個工作日（不含例假日）</p>
                <p>就會將商品送達門市或宅配地點囉～</p>
                <p>若遇到商品原料缺貨或供貨不及時</p>
                <p>出貨時間以網站公告時間為主</p>
            </div>
        </div>
        
        <br>
        <br>
        <br>

        <h2>Q3 : 下錯單/想取消訂單怎麼辦？</h2>
        <div class="QA">
            <img src="image/Q3.png">
            <div class="Ans">
                <p>如果您想更改或是取消訂單</p>
                <p>請於出貨前於客服時間撥打專線或傳遞郵件</p>
                <p>我們將儘速協助您處理訂單相關問題</p>
            </div>
        </div>
        
        <br>
        <br>
        <br>

        <h2>Q4 : 請問餅乾有七日鑑賞期嗎？</h2>
        <br>
        <div class="QA">
            <img src="image/Q4.png">
            <div class="Ans">
                <p>因餅乾本身的有效保存期限較短</p>
                <p>恕不提供七日鑑賞期哦～</p>
            </div>
        </div>
        
        <br>
        <br>
        <br>

        <h2>Q5 : 請問最佳賞味期限是多久呢？沒吃完要如何保存？</h2>
        <br>
        <br>
        <div class="QA">
            <img src="image/Q5.png">
            <div class="Ans">
                <p>建議在到貨後的3～5天食用完畢</p>
                <p>未拆封的餅乾請放置乾燥陰涼處保存</p>
                <p>而拆封後的餅乾，請放置密封盒內保存，並盡快食用完</p>
                <p>過賞味期請勿食用以免造成身體不適</p>
                <p>如果選擇不食用餅乾(作為紀念)</p>
                <p>不拆封可保存一年以上</p>
            </div>
        </div>
        
        <br>
        <br>
        <br>

        <h2>Q6 : 素食者可食用嗎？</h2>
        <div class="QA">
            <img src="image/Q6.png">
            <div class="Ans">
                <p>每一款商品下都會有成份標示</p>
                <p>目前的商品除了「墨魚餅乾」素食者無法食用外</p>
                <p>其於皆為蛋奶素</p>
            </div>
        </div>
        
        <br>
        <br>
        <br>

        <h2>Q7 : 我收到的商品有瑕疵/少寄怎麼辦？</h2>
        <br>
        <br>
        <div class="QA">
            <img src="image/Q7.png">
            <div class="Ans">
                <p>若遇到以上問題</p>
                <p>請於開箱後第一時間聯繫客服</p>
                <p>我們將儘速回覆您並處理商品等相關問題</p>
                
            </div>
        </div>

        <br>
        <br>
        <br>

        <h2>Q8 : 請問如何加入會員？加入會員又有哪些福利呢？</h2>
        <br>
        <div class="QA">
            <img src="image/Q8.png">
            <div class="Ans">
                <p>有關會員的相關問題</p>
                <p>請參考下方的會員制度</p>
                <a href="vip.jsp"><p style="text-decoration: underline;">《會員制度》</p></a>
                
            </div>
        </div>
        
        <br>
        <br>
        <br>

        <h3>有其餘問題請聯絡我們</h3>
                
        <br>
        <br>
        <br>

    </main>

    <footer>
        <br>
        <a href="#pagehead">回頁首</a>
        <br>
        <div class="hello">
            <p style="color: white;">品牌名稱｜薑餅出桃股份有限公司&nbsp;&nbsp;統編991016</p>
            <p style="color: white;">客服專線：0920201119&nbsp;&nbsp;時間00:00～23:59</p>
        </div>
        <div class="hello">
            <p style="color: white;">地址：薑餅區聖誕市糖霜路新手巷3號</p>
            <p style="color: white;">客服信箱：cookierun@gmail.com&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
        </div>
    </footer>

</body>
</html>