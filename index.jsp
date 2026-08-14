<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>homepage</title>
    <style>
        @import url(css/index.css);
        @import url(css/up_and_down.css);
		@import url(css/about\ Us.css);
        #ad-popup {
			position: fixed;
			bottom: 20px;
			right: 20px;
			background-color: white;
			border: 2px solid #ccc;
			padding: 10px;
			z-index: 9999;
			box-shadow: 0 4px 10px rgba(0,0,0,0.3);
			border-radius: 8px;
		}

		#ad-popup img {
			max-width: 200px;
			height: auto;
			display: block;
		}

		#close-ad {
			position: absolute;
			top: 4px;
			right: 8px;
			cursor: pointer;
			font-size: 16px;
			color: #888;
		}
    </style>
</head>
<body>
    <header>
        <!-- Logo -->
        <a href="index.jsp" class="logo">
            <img src="image/logo.png" alt="Logo">
        </a>
        <%
    String visitorUrl = "jdbc:mysql://localhost:3306/visitor?useSSL=false&serverTimezone=UTC";
    String shopUrl = "jdbc:mysql://localhost:3306/shop?useSSL=false&serverTimezone=UTC";
    String user = "root";
    String password = "1234";

    int visitorCount = 0;
    String imgTag = "";

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(visitorUrl, user, password);

        if (session.isNew()) {
            pstmt = conn.prepareStatement("UPDATE visitor_counter SET count = count + 1 WHERE id = ?");
            pstmt.setInt(1, 1);
            pstmt.executeUpdate();
            pstmt.close();
        }

        pstmt = conn.prepareStatement("SELECT count FROM visitor_counter WHERE id = ?");
        pstmt.setInt(1, 1);
        rs = pstmt.executeQuery();
        if (rs.next()) {
            visitorCount = rs.getInt("count");
        }
        rs.close();
        pstmt.close();
        conn.close();

        conn = DriverManager.getConnection(shopUrl, user, password);
        Random ran = new Random();
        int current_adid = ran.nextInt(3) + 1;

        pstmt = conn.prepareStatement("SELECT file_path, ad_file, link, Alternate FROM randad WHERE adid = ?");
        pstmt.setInt(1, current_adid);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            String link = rs.getString("link");
            String path = rs.getString("file_path"); 
            String file = rs.getString("ad_file");  
            String alt = rs.getString("Alternate");  

            imgTag = "<a href='https://" + link + "' target='_blank'>" +
                     "<img src='" + path + "/" + file + "' alt='" + alt + "' style='width: 200px; height: auto;'>" +
                     "</a>";
        }

        rs.close();
        pstmt.close();
        conn.close();
    } catch (Exception e) {
        imgTag = "錯誤：" + e.toString();
    }
%>

    <!-- 訪客人數顯示 -->
    <div style="text-align: center; font-size: 16px; margin-top: 10px;">
        訪客人數：<%= visitorCount %>
    </div>

    <!-- 廣告彈出視窗 -->
    <div id="ad-popup">
        <%= imgTag %>
        <span id="close-ad" onclick="document.getElementById('ad-popup').style.display='none';">✖</span>
    </div>
	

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
            <!-- 這裡是最外層div的容器 -->
        <div class="slideshow-container"  id="pagehead">
            <!-- 圖片1 的div -->
            <div class="mySlides fade">
                <a href="Newactivity1.jsp"><img src="image/activity1.png" style="width:100%"/></a>
            </div>
    
            <!-- 圖片2 的div -->
            <div class="mySlides fade">
                <a href="vip.jsp"><img src="image/activity2.png" style="width:100%"/></a>
            </div>
    
            <!-- 圖片3 的div -->
            <div class="mySlides fade">
                <a href="Newactivity2.jsp"><img src="image/activity3.png" style="width:100%"/></a>
            </div>
    
            <!-- 圖片4 的div -->
            <div class="mySlides fade">
                <img src="image/activity4.png" style="width:100%"/>
            </div>

            <!-- 圖片5 的div -->
            <div class="mySlides fade">
                <img src="image/activity5.jpg" style="width:100%"/>
            </div>

    
            <!-- 按鈕 -->
            <div class="pre" onclick="plusSlides(-1)">❮</div>
            <div class="next" onclick="plusSlides(1)">❯</div>
        </div>
        <!--顯示圓點-->
        <div style="text-align: center;">
            <span class="dot" onclick="currentSlide(0)"></span>
            <span class="dot" onclick="currentSlide(1)"></span>
            <span class="dot" onclick="currentSlide(2)"></span>
            <span class="dot" onclick="currentSlide(3)"></span>
            <span class="dot" onclick="currentSlide(4)"></span>
        </div>


        <br>
        <br>
        <br>


        <h2 style="margin: 0;">熱銷榜</h2>
        <div class="hot">
            <button class="control left" id="left-button">&lt;</button>
            <div class="hottop">
                <img src="image/Cream_Puff_Cookie.webp" alt="hottop 1" class="small">
                <img src="image/Lime_Cookie.webp" alt="hottop 2" class="large">
                <img src="image/Cheesecake_Cookie.webp" alt="hottop 3" class="small">
            </div>
            <button class="control right" id="right-button">&gt;</button>
        </div>


        <br>
        <br>
        <br>


        <h2>季節限定餅乾</h2>
        <div class="image-container">
            <div class="item">
                <img src="image/Peppernut_Cookie.webp" alt="Ginger Peppernut" style="width: 147px; margin: 0px 38px 0 15px;" />
                <p>胡椒雪球餅乾</p>
            </div>
            <div class="item">
                <img src="image/Tiramisu_Cookie.webp" alt="Ginger Tiramisu" style="width: 150px; margin: 0px 30px 0 0;" />
                <p>提拉米蘇餅乾</p>
            </div>
            <div class="item">
                <img src="image/Pudding_Cookie.webp" alt="Ginger Pudding" style="width: 160px; margin: 0px 20px 0 0;" />
                <p>布丁餅乾</p>
            </div>
            <div class="item">
                <img src="image/Eggnog_Cookie.webp" alt="Ginger Eggnog" />
                <p>甜蛋飲餅乾</p>
            </div>
            <div class="item">
                <img src="image/Lollipop_Cookie.webp" alt="Ginger Lollipop" style="width: 155px; margin: 0px 20px 0 20px;" />
                <p>棒棒糖餅乾</p>
            </div>
            <div class="item">
                <img src="image/Stollen_Cookie.webp" alt="Ginger Stollen" style="width: 178px;" />
                <p>史多倫麵包餅乾</p>
            </div>
        </div>
		
		<h1 class="fade-in-down">創辦者的話</h1>
		<br>
		<div>
			<div style="display: flex; align-items: center; gap: 20px; " class="slide-left1">
				<img src="image/about_us_xcl.png" width="150px">
				<div>
					<h3 style="text-align: left;">謝采玲</h3>
					<p>這次在 JSP 專案中，我負責搜尋、登入與優惠券功能。一路做下來，最深的感受就是：每一個 JSP 頁面其實都環環相扣，少一環都無法順利完成流程。像是登入成功後，才能正確導向個人頁面；搜尋結果要和資料庫即時連動；優惠券的條件與顯示也必須搭配會員資料。</p>
					<p>剛開始不太熟悉資料庫連線與 JSP 的語法，有時只是資料表欄位名稱拼錯、參數沒傳對，就會讓整個頁面壞掉，真的讓我體會到後端的細膩與嚴謹。雖然一開始很容易出錯，但一步步修正、查資料、問同學後，看到自己寫的功能可以正常運作，真的很有成就感。這次專案讓我理解後端不只是寫幾段程式，更像是串起整個網站的骨幹。也因為功能之間互相依賴，我學會了用全局的角度去思考每一個頁面、每一行程式碼的影響，這對我來說是一個非常寶貴的學習經驗。</p>
				</div>
			</div>
			<br>
			<p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
			<br>
			<div style="display: flex; align-items: center; gap: 20px;" class="slide-right1"> 
				<div>
					<h3 style="text-align: right; margin-right: 13px;" >陳星妤</h3>
					<p>這次期末專題讓我真正體會到前端 JSP 與後端資料庫之間資料交換的過程，也讓我實際練習了資料表設計、資料接收與處理、資料庫存取與查詢等完整流程。我學會了如何從使用者輸入中擷取資訊，並安全地儲存進 MySQL 資料庫，也能將資料動態地查詢回來並顯示在網頁上，實現互動式的系統功能。</p>

					<p>在實作過程中，遇到了不少挑戰，最困難的部分是除錯與資料格式的處理。有時畫面會因為編碼錯誤、欄位名稱不一致、SQL 語法問題或變數型別不符而無法正常顯示，甚至出現 HTTP 500 錯誤。每當畫面失效時，都必須一行一行檢查程式碼，排除變數衝突、語法錯誤，或補上漏掉的匯入類別，這個過程雖然辛苦，但也讓我在實戰中快速累積了經驗。</p>

					<p>透過這次專題，我們不僅完成了一個訂單管理系統，也對 JSP 與 MySQL 資料庫整合的概念與實作方式有了深刻的理解。這次的經驗讓我更加熟悉後端資料流程與網頁動態生成的技術。</p>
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
					<p>這次在做後端有感受到要真正架起一個網站有多困難，首先是語法的部分，比起前段真的複雜很多，有時一個小錯誤就導致整個網站無法使用，接著是連接到資料庫，雖然網站能夠做使用但常發生資料寫不進資料庫問題，即使按了F12找錯誤也很難找到，不過經過一次又一次的修正，還是有把想要的內容做出來。</p>
					<p>經過多天的熬夜，網站總算是有一個完整的架構，也很感謝所有一起努力的組員，否則一個人的話是很難完成的，但經過這一次的實作，未來也會想嘗試獨自建立一個簡單的購物網站。</p>
				</div>
			</div>
			<br>
			<p style="text-align: center; color: #ddab85ba; font-weight: 1500; line-height: 1; margin: 0; " >-------------------------------------------------------------------------------------------------------------------------------------------------------------------------</p>
			<br>
			<div style="display: flex; align-items: center; gap: 20px;" class="slide-right2"> 
				<div>
					<h3 style="text-align: right; margin-right: 13px;">潘誼</h3>
					<p>這次的專題中我學習到了很多東西，在實作前後端結合的過程中，我遇到過很多問題，資料庫查詢錯誤、各式各樣的報錯，我一遍又一遍的檢查所有代碼，有時只是一點小小的錯誤像是打錯字，有時是程式的邏輯有問題需要大幅修改，雖然過程非常艱辛但這些依舊是我寶貴的經驗，這次我主要負責的部分是產品的展示、切換排序、管理，完整的寫出一個商品系統真的讓我學習到很多東西，除此之外還有會員登入的方面，我嘗試使用cookie來儲存、檢查登入狀態，並將管理員與會員分開儲存，在完成網頁的過程中我認為考慮各種可能發生的情況也是非常重要的，這樣才能避免各種報錯直接跳出來，這是收穫滿滿的一學期。</p>
				</div>
				<img src="image/about_us_py.png" width="150px">
			</div>
			<br>
		</div>
        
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

<script src="./js/homepage.js"></script>
<script src="./js/up_and_down.js"></script>


</body>
</html>
