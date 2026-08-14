<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 
<%@ page import="java.io.PrintWriter" %>
<%@ include file="account_check.jspf" %> 

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>wishlist</title>
    <style>
        @import url(css/account.css);
        @import url(css/up_and_down.css);
    </style>

</head>
<script src="https://code.iconify.design/iconify-icon/1.0.7/iconify-icon.min.js"></script>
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
        <div class="member-center">
            <!-- Tab Navigation -->
            <div class="tabs">
                <button class="tab" data-tab="personal-info" onclick="window.location.href='account.jsp'">個人資訊</button>
                <button class="tab" data-tab="coupons"onclick="window.location.href='coupon.jsp'">商店兌換券</button>
                <button class="tab" data-tab="purchase_history" onclick="window.location.href='history_order.jsp'">歷史訂單</button>
                <button class="tab active" data-tab="follow_list" onclick="window.location.href='wishlist.jsp'">追蹤清單</button>
            </div>

            <%
				request.setCharacterEncoding("UTF-8");

				String account = (String) session.getAttribute("account");
				if (account == null || account.trim().isEmpty()) {
                %>
                <script>
                    alert("登入已逾時，請重新登入！");
                    window.location.href = "login.jsp";
                </script>
               <%
                    return;
                }
				%>
            <% 
				int userId = -1;
				List<Map<String, String>> wishlistItems = new ArrayList<>();

				try {
					Class.forName("com.mysql.cj.jdbc.Driver");
					try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234")) {

						// 取得使用者 ID
						String userSql = "SELECT id FROM data WHERE account = ?";
						try (PreparedStatement stmt = conn.prepareStatement(userSql)) {
							stmt.setString(1, account);
							try (ResultSet rs = stmt.executeQuery()) {
								if (rs.next()) {
									userId = rs.getInt("id");
								} else {
									out.print("使用者不存在！");
									return;
								}
							}
						}

						// 查詢 wishlist 與產品資料
						String sql = "SELECT p.product_id, p.name, p.image_url, p.image_alt FROM wishlist w JOIN products p ON w.product_id = p.product_id WHERE w.id = ?";
						try (PreparedStatement stmt = conn.prepareStatement(sql)) {
							stmt.setInt(1, userId);
							try (ResultSet rs = stmt.executeQuery()) {
								while (rs.next()) {
									Map<String, String> item = new HashMap<>();
									item.put("id", rs.getString("product_id"));
									item.put("name", rs.getString("name"));
									item.put("image_url", rs.getString("image_url"));
									item.put("image_alt", rs.getString("image_alt"));
									wishlistItems.add(item);
								}
							}
						}

					}
				} catch (Exception e) {
					out.println("發生錯誤：" + e.getMessage());
					e.printStackTrace(new PrintWriter(out));
				}
				
			   %>

			<h2 style="color: #835d41;">追蹤清單</h2>
			<div class="image-gallery">
			<%
				if (wishlistItems.isEmpty()) {
			%>
				<p>目前沒有追蹤任何商品。</p>
			<%
				} else {
					for (Map<String, String> item : wishlistItems) {
			%>
				<div class="item">
					<img src="<%= item.get("image_url") %>" alt="<%= item.get("image_alt") %>">
					<p style="color: #835d41; font-weight: bold;font-size: 20px;text-align: center; margin: 20px;"><%= item.get("name") %></p>
					<form action="wishlist.jsp" method="get" style="margin-top: 5px;">
						<input type="hidden" name="product_id" value="<%= item.get("id") %>">
						<input type="hidden" name="action" value="remove">
					</form>
				</div>
			<%
					}
				}
			%>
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
    <script src="./js/account.js"></script>
</html>
