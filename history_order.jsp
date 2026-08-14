<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 
<%@ include file="account_check.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>account</title>
    <style>
        @import url(css/account.css);
        @import url(css/up_and_down.css);
    </style>
<%
    Class.forName("com.mysql.cj.jdbc.Driver");

    String url = "jdbc:mysql://localhost/shop?serverTimezone=UTC";
    Connection con = DriverManager.getConnection(url, "root", "1234");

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
    String name = "", mail = "", phone = "", birth = "";

    PreparedStatement pstmt = null;
    ResultSet rs = null;
    String sql = "SELECT name, mail, phone, birth FROM data WHERE account = ?";

    try {
        if (account != null && !account.isEmpty()) {
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, account);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                name = rs.getString("name");
                mail = rs.getString("mail");
                phone = rs.getString("phone");
                birth = rs.getString("birth");
            }
        }
    } catch (Exception e) {
        out.println("資料庫連接或查詢失敗：" + e.getMessage());
    } finally {
        if (rs != null) {
            try { rs.close(); } catch (Exception e) { e.printStackTrace(); }
        }
        if (pstmt != null) {
            try { pstmt.close(); } catch (Exception e) { e.printStackTrace(); }
        }
        if (con != null) {
            try { con.close(); } catch (Exception e) { e.printStackTrace(); }
        }
    }
%>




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
    <div class="hello" id="pagehead" style="padding: 10px 10%;">
        <h2><%= name%>您好</h2>
        <a href="account_logout.jsp">
            <h2>會員登出</h2>
        </a>

    </div>
        

        <div class="member-center">
            <!-- Tab Navigation -->
            <div class="tabs">
                <button class="tab" data-tab="personal-info" onclick="window.location.href='account.jsp'">個人資訊</button>
                <button class="tab" data-tab="coupons"onclick="window.location.href='coupon.jsp'">商店兌換券</button>
                <button class="tab active" data-tab="purchase_history" onclick="window.location.href='history_order.jsp'">歷史訂單</button>
                <button class="tab" data-tab="follow_list" onclick="window.location.href='wishlist.jsp'">追蹤清單</button>
            </div>
			<%
				request.setCharacterEncoding("UTF-8");

				String acc = (String) session.getAttribute("account");

				int userId = -1;

				Connection conn = null;

				try {
					Class.forName("com.mysql.cj.jdbc.Driver");
					conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234");

					// 取得使用者 ID
					String sqlUser = "SELECT id FROM data WHERE account = ?";
					pstmt = conn.prepareStatement(sqlUser);
					pstmt.setString(1, acc);
					rs = pstmt.executeQuery();

					if (rs.next()) {
						userId = rs.getInt("id");
					} else {
						out.println("使用者不存在！");
						return;
					}
					rs.close();
					pstmt.close();

					// 查詢該使用者所有訂單 (假設訂單表欄位 user_id 指向使用者)
					String orderSql = "SELECT o.*, c.coupon_item " +
									  "FROM `order` o " +
									  "LEFT JOIN coupon2 c ON o.id = c.id AND o.coupon_id = c.coupon_id " +
									  "WHERE o.id = ? " +
									  "ORDER BY o.order_time DESC";
					pstmt = conn.prepareStatement(orderSql);
					pstmt.setInt(1, userId);
					rs = pstmt.executeQuery();
					boolean hasOrder = false;

					while (rs.next()) {
						hasOrder = true; 
						int orderId = rs.getInt("order_id");
						String recipient = rs.getString("recipient_name");
						String rphone = rs.getString("recipient_phone");
						String email = rs.getString("recipient_email");
						String store = rs.getString("receiving_store");
						String couponId = rs.getString("coupon_id");
						String couponItem = rs.getString("coupon_item");
						int totalPrice = rs.getInt("totalprice");
						String orderTime = rs.getString("order_time");
			%>
			<div class="container">
				<div class="section">
					<div class="purchase">


						<div style="padding: 0px 40%;" >
							<h3 style="color: #835d41; font-weight: bold;">訂單編號：<%= orderId %></h3>
							<h3 style="color: #835d41; font-weight: bold;">訂購時間：<%= orderTime %></h3>
							<h3 style="color: #835d41; font-weight: bold;">收件人：<%= recipient %></h3>
							<h3 style="color: #835d41; font-weight: bold;">電話：<%= rphone %></h3>
							<h3 style="color: #835d41; font-weight: bold;">Email：<%= email %></h3>
							<h3 style="color: #835d41; font-weight: bold;">取貨門市：<%= store %></h3>
							<h3 style="color: #835d41; font-weight: bold;">
								使用兌換券：<%= (couponId != null && !couponId.isEmpty()) ? couponItem + "（" + couponId + "）" : "未使用" %>
							</h3>

							<h3 style="color: #835d41;font-weight: bold;">商品明細：</h3>

							<table border="1" cellpadding="10">
								<tr>
									<th>商品名稱</th>
									<th>單價</th>
									<th>數量</th>
									<th>小計</th>
								</tr>

								<%
									// 查詢該訂單明細
									PreparedStatement pstmt2 = null;
									ResultSet rs2 = null;
									try {
										String detailSql = "SELECT name, price, quantity, subtotal FROM orders_detail WHERE order_id = ?";
										pstmt2 = conn.prepareStatement(detailSql);
										pstmt2.setInt(1, orderId);
										rs2 = pstmt2.executeQuery();

										while (rs2.next()) {
								%>
								<tr>
									<td><%= rs2.getString("name") %></td>
									<td><%= rs2.getInt("price") %></td>
									<td><%= rs2.getInt("quantity") %></td>
									<td><%= rs2.getInt("subtotal") %></td>
								</tr>
								<%
										}
									} catch (Exception e) {
										out.println("錯誤：" + e.getMessage());
									} finally {
										if(rs2 != null) rs2.close();
										if(pstmt2 != null) pstmt2.close();
									}
								%>
							</table>

							<h3>總金額：<%= totalPrice %> 元</h3>
						</div>
					</div>
				</div>
					
			</div>

			<%
					} // while 結束

					if (!hasOrder) {
			%>
					<div class="container">
						<div class="section">
							<div style="padding: 0px 40%;">
								<h3 style="color: #835d41; font-weight: bold;">目前沒有任何消費紀錄。</h3>
							</div>
						</div>
					</div>
			<%
					} // if (!hasOrder) 結束
				} catch (Exception e) {
					out.println("錯誤：" + e.getMessage());
				} finally {
					if (rs != null) rs.close();
					if (pstmt != null) pstmt.close();
					if (conn != null) conn.close();
				}
			%>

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

</body>
</html>
