<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>
<%@ include file="admin_check.jspf" %>
<html>
<head>
	<title>訂單管理</title>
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

		.order-grid {
			display: grid;
			grid-template-columns: repeat(3, 1fr);  /* 每行固定三張 */
			gap: 20px;
			padding: 20px;
		}

        .order-card {
            border: 2px solid #c9a78b;
            border-radius: 12px;
            padding: 20px;
            background-color: #fffaf5;
            box-shadow: 2px 2px 8px rgba(0, 0, 0, 0.1);
        }

        .order-card h3 {
            color: #835d41;
            font-weight: bold;
            margin: 5px 0;
        }

        .order-card table {
            width: 100%;
            margin-top: 10px;
            border-collapse: collapse;
        }

        .order-card th, .order-card td {
            border: 1px solid #ccc;
            padding: 8px;
            text-align: center;
        }
    </style>
</head>
<body>
    <h1>親愛的管理員，歡迎來到訂單管理！</h1>

    <a href="index.jsp"><button type="button" class="btn">回商店首頁</button></a>
    <a href="admin_home.jsp"><button type="button" class="btn">回管理後臺首頁</button></a>
    <a href="ProductManagement.jsp" class="btn">管理商品</a>
    <a href="admin.jsp" class="btn">管理優惠券</a>
    <a href="admin_logout.jsp" class="btn">登出</a>

    <h3>左右滑動查看更多信息</h3>
    <hr/>

<%
	request.setCharacterEncoding("UTF-8");
	String acc = (String) session.getAttribute("account");


	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;

	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234");

		String orderSql = "SELECT o.*, c.coupon_item, d.account " +
						  "FROM `order` o " +
						  "LEFT JOIN coupon2 c ON o.id = c.id AND o.coupon_id = c.coupon_id " +
						  "JOIN data d ON o.id = d.id " +
						  "ORDER BY o.order_time DESC";
		pstmt = conn.prepareStatement(orderSql);
		rs = pstmt.executeQuery();
%>

<div class="order-grid">
<%
		while (rs.next()) {
			int orderId = rs.getInt("order_id");
			String account = rs.getString("account");
			String recipient = rs.getString("recipient_name");
			String rphone = rs.getString("recipient_phone");
			String email = rs.getString("recipient_email");
			String store = rs.getString("receiving_store");
			String couponId = rs.getString("coupon_id");
			String couponItem = rs.getString("coupon_item");
			int totalPrice = rs.getInt("totalprice");
			String orderTime = rs.getString("order_time");
%>
	<div class="order-card">
		<h3>帳號：<%= account %></h3>
		<h3>訂單編號：<%= orderId %></h3>
		<h3>訂購時間：<%= orderTime %></h3>
		<h3>收件人：<%= recipient %></h3>
		<h3>電話：<%= rphone %></h3>
		<h3>Email：<%= email %></h3>
		<h3>取貨門市：<%= store %></h3>
		<h3>
			使用兌換券：<%= (couponId != null && !couponId.isEmpty()) ? couponItem + "（" + couponId + "）" : "未使用" %>
		</h3>

		<h3>商品明細：</h3>
		<table>
			<tr>
				<th>商品名稱</th>
				<th>單價</th>
				<th>數量</th>
				<th>小計</th>
			</tr>
<%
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
				out.println("明細錯誤：" + e.getMessage());
			} finally {
				if (rs2 != null) rs2.close();
				if (pstmt2 != null) pstmt2.close();
			}
%>
		</table>
		<br>
		<h3>總金額：<%= totalPrice %> 元</h3>
	</div>
<%
		} // end while
%>
</div> <!-- end .order-grid -->

<%
	} catch (Exception e) {
		out.println("錯誤：" + e.getMessage());
	} finally {
		if (rs != null) rs.close();
		if (pstmt != null) pstmt.close();
		if (conn != null) conn.close();
	}
%>

</body>
</html>
