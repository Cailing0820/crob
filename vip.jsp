<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ include file="account_check.jspf" %> 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>會員制度</title>
    <style>
        @import url(css/up_and_down.css);
        @import url(css/vip.css);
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

    <main >
        <h1  id="pagehead">＼會員制度／</h1>
        <br>
        <br>
        <h2 style=" line-height:1.2;">加入〝薑餅出桃〞會員</h2>
        <h2 style=" line-height:1; margin: 0;">即享三大優惠！</h2>
        <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >------------------------</p>
        <div style="margin:0px 33% ;">
            <ul style="list-style-type:square;">
                <li>首次加入及獲新會員特殊款餅乾</li>
                <li>會員專屬生日禮物</li>
				<li>不定期掉落的兌換券</li>
            </ul>
            <br>
            <br>
        </div>
        <div style="text-align: center;">
            <img src="image/vip.png" width="80%" >
            <br>
            <br>
        </div>
        <h1 style="text-align: center; font-weight:1500; color: white;  background-color: #70482b; display: inline-block; margin: 0 28%; padding: 0 5px;" ><a href="account.jsp">快來登錄會員，享盡多種福利吧！</a></h1>
        <br>
        <br>
        <p style="text-align: center; color: #70482b; font-weight: 1500;  " >．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．</p>
        <br>
        <h3 >＼會員制度注意事項／</h3>
        <div style="margin:0px 20% ;">
            <ul style="line-height: 1.8;">
                <li>註冊會員時，請完整填寫資料，爲確保您的權益，請務必填寫電子郵件及手機</li>
                <li>會員相關資訊、優惠最新消息，將發送至註冊時填寫之電子郵件及手機若因故未填寫導致系統無法成功判讀，將不協助補發相關優惠</li>
                <li>首次加入會員，將獲得新會員特殊款餅乾，可於首次下單時兌換，兌換日期沒有期限</li>
                <li>生日兌換券，將於生日當月1號匯入會員帳號，請確認註冊時已填寫生日，生日兌換券使用期限爲發放後起算180天（依頁面顯示日期為準）</li>
                <li>不定期掉落的商品兌換券，請於限時內兌換完畢</li>
                <li>薑餅出逃官網保有活動之調整、解釋或終止活動之權益</li>
            </ul>
        </div>
        <br>
        <p style="text-align: center; color: #70482b; font-weight: 1500;  " >．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．．</p>
        <br>
        <h3 >＼商品兌換券&生日禮QA／</h3>
        <br>
        <div style="margin:0px 20% ;">
            <ul style="list-style-type: 'Ｑ';">
                <li> &nbsp如何獲得商品兌換券和生日禮？</li>
            </ul>
            <ul style="list-style-type: 'Ａ';">
                <li> &nbsp加入會員即可獲得新會員特殊款餅乾兌換券，其餘兌換券則不定期掉落，請關注首頁資訊 <br>
                     &nbsp，生日時即可獲得對應等級的生日兌換券</li>
            </ul>
            <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >---------------------------------------------------------------------------------------------------</p>
             
            <ul style="list-style-type: 'Ｑ';">
                <li> &nbsp商品兌換券和生日禮的發放時間？</li>
            </ul>
            <ul style="list-style-type: 'Ａ';">
                <li> &nbsp商品兌換券｜新會員特殊款餅乾兌換券於加入會員發放，其餘不定期掉落 <br>
                    &nbsp生日禮｜於會員生日的當月1號發放</li>
            </ul>
            <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >---------------------------------------------------------------------------------------------------</p>

            <ul style="list-style-type: 'Ｑ';">
                <li> &nbsp商品兌換券和生日禮會不會到期？</li>
            </ul>
            <ul style="list-style-type: 'Ａ';">
                <li> &nbsp商品兌換券於各自規定的期限內兌換完畢 <br>
                    &nbsp生日禮需於180天內使用完畢 <br>
                </li>
            </ul>
            <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >---------------------------------------------------------------------------------------------------</p>                       

            <ul style="list-style-type: 'Ｑ';">
                <li> &nbsp商品兌換券使用及生日禮兌換有沒有限制？</li>
            </ul>
            <ul style="list-style-type: 'Ａ';">
                <li> &nbsp兩者皆於下單時使用即可，優惠券不可合併使用 ～歡迎多加利用～</li>
            </ul>
            <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >---------------------------------------------------------------------------------------------------</p>   

            <ul style="list-style-type: 'Ｑ';">
                <li> &nbsp要怎麼使用商品兌換券和生物禮？</li>
            </ul>
            <ul style="list-style-type: 'Ａ';">
                <li> &nbsp結帳時頁面會自動匯入可使用的商品兌換券、生日禮，可自行選擇是否使用 </li>
            </ul>
                         


        </div>
        <br>
        <a href="FAQ.jsp">
            <p style="text-align: center; color: rgb(124, 124, 124); text-decoration: underline;">點擊回到"常見問題"</p>
        </a>
        <br>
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