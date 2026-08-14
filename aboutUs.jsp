<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 
<%@ include file="account_check.jspf" %> 

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us</title>
    <style>
        @import url(css/up_and_down.css);
        @import url(css/about\ Us.css);

    </style>
</head>
<body>





    <header >
        <!-- Logo -->
        <a href="index.jsp" class="logo">
            <img src="image/logo.png" alt="Logo">
        </a>

        <!-- Main Menu -->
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

        <!-- Icons -->
        <div class="icons">
            <a href="account.jsp" class="mdi--account"></a>
            <a href="cart.jsp" class="tabler--shopping-cart"></a>
        </div>
    </header>
        <!-- 跑馬燈容器 -->
        <div class="marquee-container" >
            <div class="marquee-content">
                歡迎光臨我們的店鋪！最新聖誕節活動正在進行中，快來參加吧！🎄 聖誕限定，溫暖上市！
                特別推出聖誕節限量口味，包括胡椒雪餅、棒棒糖、以及融化在口中的提拉米蘇口味餅乾，搭配可愛包裝，是送禮或分享的最佳選擇！限時供應，錯過要等一年！
            </div>
        </div>
		
		
		

    

    <main>
        <article>
            <img src="image/about_us_cover.png" style="width: 100%; display: block;margin: 0 ; "id="pagehead" >
            <br>
            <h1 >＼關於薑餅出桃／</h1>
            <h3  style="line-height:1.2;">把給予他人所有的祝福和感謝都化為薑餅人送出吧！</h3>
            <br>
            <div style="margin:0px 20% ;">
                <p>該品牌的推出源自於一款遊戲「跑跑薑餅人」，每一隻薑餅人不只有不一樣的口味還擁有獨一無二的樣貌、性格、故事還有代表的祝福。</p>
                <p>我們希望每個人在這裡都能找到屬於自己的薑餅人，或是透過薑餅人把平常不好意思說出口的話語傳遞出去，讓收到的人也能感受到滿滿的幸福感。</p>
            </div>
            <br>

            <h1 class="fade-in-down">薑餅出桃的３大堅持</h1>
            <div style="display: flex; justify-content: space-between; gap: 20px; padding: 30px 20px;">
                <div class="fade-in-up" style="flex: 1; border: 2px solid #70482b; padding: 20px 20px 10px 20px; border-radius: 8px;">
                    <img src="image/about_us1.png" style="display: block; margin: 0 auto; height: 150px; margin-bottom: 20px;">
                    <h3>1.快速完成訂單的講究</h3>
                    <p style="text-align: center;">安心新鮮現做 X 薑餅人專賣</p>
                    <p>薑餅出桃始終堅持安心．安全．美味，每一個餅乾都是在收到訂單之後才會製作，不會出現販賣滯銷商品的問題，製作完成的當天就會以最快的速度完成發貨，讓客人們能儘快享受到薑餅人的美味。</p>
                </div>

                <div class="fade-in-up" style="flex: 1; border: 2px solid #70482b; padding: 20px 20px 10px 20px; border-radius: 8px;">
                    <img src="image/about_us2.png" style="display: block; margin: 0 auto; height: 150px; margin-bottom: 20px;">
                    <h3>2.百吃不厭的味道</h3>
                    <p>薑餅出桃堅持手工製作，不使用防腐劑或安定劑等人工添加劑，餅乾基底使用了最高級的麵粉、在地的老薑和無菌蛋製成；糖霜的顏色則來從天然植物中提取，各種款式的味道也都源自於當地的各種農產品，並非香精調製。講究的食材加上獨特的烘烤技術就是薑餅出桃的美味秘訣</p>
                </div>

                <div class="fade-in-up" style="flex: 1; border: 2px solid #70482b; padding: 20px 20px 10px 20px; border-radius: 8px;">
                    <img src="image/about_us3.png" style="display: block; margin: 0 auto; height: 150px; margin-bottom: 20px;">
                    <h3>3.源源不絕的驚喜</h3>
                    <p style="text-align: center;">限時折扣 X 節慶新品</p>
                    <p>薑餅出桃時不時會推出全新的活動和產品，讓顧客每次都能在口味上、視覺上感受到新意。配合各種節慶，我們設計了獨特的節日款餅乾與應景包裝，讓每一份薑餅都不僅僅是一份點心，更是一份有溫度的節日祝福。</p>
                </div>
            </div>
            <br>

            <h1 class="fade-in-down">創辦者的話</h1>
            <br>
            <div>
                <div style="display: flex; align-items: center; gap: 20px; " class="slide-left1">
                    <img src="image/about_us_xcl.png" width="150px">
                    <div>
                        <h3 style="text-align: left;">謝采玲</h3>
                        <p>我們的品牌堅持採用純天然原料，並專注於使用台灣本地的優質食材。我們致力於確保每一塊餅乾的品質不僅健康，更是美味可口，讓顧客在四季中都能享受到幸福的滋味。未來，我們將持續不斷地創新，勇於嘗試各種新口味，並與其他知名品牌合作，推出令人驚喜的新奇產品，為顧客帶來更多的美味奇蹟</p>
                    </div>
                </div>
                <br>
                <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
                <br>
                <div style="display: flex; align-items: center; gap: 20px;" class="slide-right1"> 
                    <div>
                        <h3 style="text-align: right; margin-right: 13px;" >陳星妤</h3>
                        <p >關於這個品牌，為了響應聖誕節，推出了十分應景的薑餅人，並結合了遊戲跑跑薑餅人，讓產品能吸引年輕人的興趣，進而推廣我們的品牌</p>
                    </div>
                    <img src="image/about_us_cxy.png" width="150px">
                </div>
                <br>
                <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
                <br>
                <div style="display: flex; align-items: center; gap: 20px;" class="slide-left2">
                    <img src="image/about_us_zzq.png" width="150px">
                    <div>
                        <h3 style="text-align: left;">張芷晴</h3>
                        <p>跑跑薑餅人一直是我們童年的回憶，每次都會想這些餅乾真的能存在嗎，所以天馬行空地想把這些餅乾化為現實，創立了一個製作同款薑餅人的品牌，讓大家都能回到小時候最純真的那段時光</p>
                    </div>
                </div>
                <br>
                <p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
                <br>
                <div style="display: flex; align-items: center; gap: 20px;" class="slide-right2"> 
                    <div>
                        <h3 style="text-align: right; margin-right: 13px;">潘誼</h3>
                        <p>每次玩跑跑薑餅人時，總是想著「要是裡面的餅乾真的能吃就好了！」，於是就有了這麼一間店，致力於為每個顧客帶來不一樣的體驗，有蘇打的清涼、冬日的溫暖、傳統的風味，讓每個進入這家店的人都能品嘗不同的風味</p>
                    </div>
                    <img src="image/about_us_py.png" width="150px">
                </div>
                <br>
            </div>
        </article>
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
    <script src="js/about US.js"></script>


</body>
</html>
