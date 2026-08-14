<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*, java.text.SimpleDateFormat, java.util.TimeZone, java.util.List, java.util.ArrayList, java.util.Map, java.util.HashMap" %>
<%@ include file="account_check.jspf" %> 

<%
    // 取得商品ID
    String idParam = request.getParameter("id");
    if (idParam == null || !idParam.matches("\\d+")) {
        out.print("<p>不合法的商品 ID！</p>");
        return;
    }
    int productId = Integer.parseInt(idParam);

    // 載入 JDBC Driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    // 連接資料庫
    try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234");
         PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM products WHERE product_id = ?")) {
         
        pstmt.setInt(1, productId);
        try (ResultSet rs = pstmt.executeQuery()) {
            if (!rs.next()) {
                out.print("<p>找不到該商品！</p>");
                return;
            }
			
		PreparedStatement ratingStmt = conn.prepareStatement(
			"SELECT COUNT(*) AS count, AVG(rating) AS average FROM Comment WHERE product_id = ?");
		ratingStmt.setInt(1, productId);
		ResultSet ratingRs = ratingStmt.executeQuery();

		double avgRating = 0.0;
		int reviewCount = 0;

		if (ratingRs.next()) {
			reviewCount = ratingRs.getInt("count");
			avgRating = ratingRs.getDouble("average");
		}

		request.setAttribute("avgRating", avgRating);
		request.setAttribute("reviewCount", reviewCount);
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
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= rs.getString("name") %></title>
    <style>
        @import url(css/up_and_down.css);
        @import url(css/simple_product.css);
        @import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css");
        @import url("https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined");
    </style>
</head>

<body>
    <header>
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


        <div class="product-page">
            <div class="product-image">
                <!--商品圖片與替代文字--><img src="<%= rs.getString("image_url") %>" alt="<%= rs.getString("image_alt") %>">
            </div>
            <div class="product-details">
                <!--商品名稱--><h2><%= rs.getString("name") %></h2>
                <!--語錄--><h3 style="color: #e3a270; font-weight: 500;"><%= rs.getString("quote") %></h3><hr class="hr1">
                <!--價格--><h2 class="price" style="display: inline;">NT$<%= rs.getInt("price") %></h2>
                           <p style="display: inline; color:#624931">&nbsp;&nbsp;&nbsp;&nbsp; 庫存:<%= rs.getInt("stock") %>個</p>
                <div class="rating">
                    
                    <span class="reviews"> 
						<span class="rating-score">平均評分：
							<%= String.format("%.1f", (Double)request.getAttribute("avgRating")) %> 分&nbsp;|
						</span>
						<span class="review-count">
							<%= (Integer)request.getAttribute("reviewCount") %> 個評論
						</span>
					</span>
                </div>
				
				<style>
					#quantity {
						border: none;
						background: none;
						width: 20px;
						text-align: center;
						font-size: 16px;
						pointer-events: none;
						outline: none;
					}
					
					/* 加入購物車按鈕 */
					.add-to-cart {
						background-color: #c68b1c; 
						color: white;
						border: none;
						padding: 15px 30px;
						font-size: 16px;
						cursor: pointer;
						border-radius: 4px;
						margin: 0;
						width: 140px;
						height: 40px;
						display: flex; 
						align-items: center;
						justify-content: center; /* 按鈕文字置中 */
						flex-direction: row;
						transition: background-color 0.3s ease;
					}

					/* 加入購物車按鈕懸停效果 */
					.add-to-cart:hover {
						background-color: #e69500; 
					}

				</style>
				<div class="quantity">
				  <button type="button" id="minus">-</button>
				  <input type="text" id="quantity" name="quantity" value="1" size="2" readonly>
				  <button type="button" id="plus">+</button>
				</div>

				<form id="addToCartForm">
				  <!-- product_id 從後端帶入 -->
				  <input type="hidden" name="product_id" value="<%= rs.getString("product_id") %>">
				  <input type="hidden" name="quantity" id="formQuantity" value="1">
				  <button type="button" class="add-to-cart" onclick="submitCartForm()">加入購物車</button><div id="resultMessage" style="margin-top:10px;color:green;  display: inline-block;"></div>				  
				  <!-- 加入顯示回應訊息的區塊 -->
				</form>

				
								
				<div class="product-details2">
				  <div class="button-container">
					<button class="add-to-wishlist" data-product-id="<%= rs.getInt("product_id") %>" data-state="add" onclick="toggleWishlist(this)">
					  <span class="wishlist-icon">♡</span> 加入追蹤清單
					</button>
				  </div>
				</div>

            </div>
        </div>
        <!-- 新增描述和評價切換按鈕 -->
        <div class="description-reviews-toggle">
            <button class="show-description" onclick="showDescription()">商品描述</button>
            <button class="show-reviews" onclick="showReviews()">商品評價</button>
        </div>
        <hr class="hr2">
        <!-- 商品描述和商品評價區域 -->
        <div id="product-description" style="display: block;">
            <!--商品描述標題--><h3><%= rs.getString("description") %></h3><br>
            <h3>外型</h3>
            <!--商品外型--><p><%= rs.getString("appearance") %></p><br>
            <h3>口味</h3>
            <!--商品口味--><p><%= rs.getString("taste") %></p>
        </div>
        <div id="product-reviews" style="display: none;" >
            <!-- 留言表單 -->
			<form action="Product_Comment.jsp" method="post" style="
				max-width: 500px;
				margin: 30px auto;
				padding: 20px;
				border: 1px solid #ccc;
				border-radius: 12px;
				box-shadow: 0 4px 12px rgba(0,0,0,0.1);
				background-color: #fefefe;
				font-family: 'Arial', sans-serif;
			">
				<h3 style="margin-bottom: 20px; color: #444;">留下你的評價吧!</h3>

				<label style="display: block; margin-bottom: 10px; color: #333;">姓名：</label>
				<input type="text" name="name" required style="
					width: 100%;
					padding: 10px;
					font-size: 16px;
					border: 1px solid #ccc;
					border-radius: 6px;
					margin-bottom: 20px;
				">

				<label style="display: block; margin-bottom: 10px; color: #333;">評分：</label>
				<select name="rating" required style="
					width: 100%;
					padding: 10px;
					font-size: 16px;
					border: 1px solid #ccc;
					border-radius: 6px;
					margin-bottom: 20px;
				">
					<option value="5">⭐⭐⭐⭐⭐</option>
					<option value="4">⭐⭐⭐⭐</option>
					<option value="3">⭐⭐⭐</option>
					<option value="2">⭐⭐</option>
					<option value="1">⭐</option>
				</select>

				<label style="display: block; margin-bottom: 10px; color: #333;">留言：</label>
				<textarea name="comment" rows="5" required style="
					width: 100%;
					padding: 10px;
					font-size: 16px;
					border: 1px solid #ccc;
					border-radius: 6px;
					resize: vertical;
					margin-bottom: 20px;
				"></textarea>

				<!-- 藏商品ID -->
				<input type="hidden" name="product_id" value="<%= productId %>">

				<button type="submit" style="
					background-color: #624931;
					color: #fff;
					padding: 10px 20px;
					font-size: 16px;
					border: none;
					border-radius: 6px;
					cursor: pointer;
					transition: background-color 0.3s ease;
				">送出留言</button>
			</form>

		<%
			// 讀取留言並顯示（分頁與評分統計）
			int currentPage = 1;
			int commentsPerPage = 5;
			if (request.getParameter("page") != null) {
				try {
					currentPage = Integer.parseInt(request.getParameter("page"));
				} catch (NumberFormatException e) {
					currentPage = 1;
				}
			}
			if (currentPage < 1) currentPage = 1;

			int startIndex = (currentPage - 1) * commentsPerPage;

			// 留言資料容器
			int totalReviews = 0;
			int[] ratingCounts = new int[5];
			double ratingSum = 0.0;
			List<Map<String, Object>> allComments = new ArrayList<>();

			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				String url = "jdbc:mysql://localhost/shop?serverTimezone=Asia/Taipei";
				Connection con = DriverManager.getConnection(url, "root", "1234");

				// 撈特定商品的留言
				PreparedStatement stmt = con.prepareStatement("SELECT * FROM Comment WHERE product_id = ? ORDER BY comment_date DESC");
				stmt.setInt(1, productId);
				ResultSet rsComments = stmt.executeQuery();

				while (rsComments.next()) {
					int rating = rsComments.getInt("rating");
					ratingSum += rating;
					ratingCounts[rating - 1]++;
					totalReviews++;

					Map<String, Object> commentData = new HashMap<>();
					commentData.put("name", rsComments.getString("name"));

					SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd HH:mm");
					sdf.setTimeZone(TimeZone.getTimeZone("Asia/Taipei"));
					commentData.put("date", sdf.format(rsComments.getTimestamp("comment_date")));

					commentData.put("rating", rating);
					commentData.put("comment", rsComments.getString("comment"));
					allComments.add(commentData);
				}

				double averageRating = totalReviews > 0 ? ratingSum / totalReviews : 0;
				int totalPages = (int) Math.ceil((double) totalReviews / commentsPerPage);

				if (currentPage > totalPages && totalPages > 0) currentPage = totalPages;
				if (currentPage < 1) currentPage = 1;

				startIndex = (currentPage - 1) * commentsPerPage;

				List<Map<String, Object>> pageComments = allComments.subList(
					Math.min(startIndex, allComments.size()), 
					Math.min(startIndex + commentsPerPage, allComments.size())
				);
		%>

			<!-- 評論統計區塊 -->
			<div style="display: flex; margin-top: 40px; padding: 20px; background-color: #f9f9f9; border-radius: 10px; gap: 40px; align-items: flex-start;">
				<div style="width: 30%; padding: 10px;">
					<p style="font-size: 18px; color: #624931; font-weight:bold;">總留言數：<strong><%= totalReviews %></strong> 則</p>
					<p style="font-size: 18px; color: #d48b03; font-weight:bold;">平均評分：<strong><%= String.format("%.1f", averageRating) %></strong> 分</p>
				</div>

				<div style="width: 70%; padding: 10px;">
					<% for (int i = 4; i >= 0; i--) { 
						int starLevel = i + 1;
						double percent = totalReviews > 0 ? (ratingCounts[i] * 100.0 / totalReviews) : 0;
					%>
					<div style="display: flex; align-items: center; margin-bottom: 6px; font-size: 14px;">
						<span><%= starLevel %> 星</span>
						<div style="flex: 1; margin: 0 10px; background-color: #ddd; border-radius: 5px; height: 12px; position: relative;">
							<div style="width: <%= percent %>%; background-color: #d48b03; height: 12px; border-radius: 5px;"></div>
						</div>
						<span><%= ratingCounts[i] %> 則</span>
					</div>
					<% } %>
				</div>
			</div>

			<!-- 留言列表 -->
			<div style="margin-top: 40px;">
				<h3 style="color: #624931; font-weight: 600;">用戶留言</h3>
				<hr>
				<% if (totalReviews == 0) { %>
					<p>目前還沒有留言，快來當第一位評論者吧！</p>
				<% } else { 
					for (Map<String, Object> comment : pageComments) {
				%>
				<div style="margin-bottom: 20px; padding-bottom: 15px; border-bottom: 1px solid #ddd;">
					<div style="font-weight: bold; color: #624931;">
						<%= comment.get("name") %> 
						<span style="font-weight: normal; color: #888; font-size: 12px;">| <%= comment.get("date") %></span>
					</div>
					<div style="color: #d48b03; margin: 5px 0;">
						<% 
						int starCount = (int) comment.get("rating");
						for (int i = 0; i < starCount; i++) {
						%>
							<i class="fas fa-star"></i>
						<% } %>
						<% for (int i = starCount; i < 5; i++) { %>
							<i class="far fa-star"></i>
						<% } %>
					</div>
					<p style="white-space: pre-wrap; font-size: 14px;"><%= comment.get("comment") %></p>
				</div>
				<% } } %>

				<!-- 分頁 -->
				<div style="margin-top: 30px; text-align: center;">
					<%
						String baseUrl = "/crob/Product.jsp?id=" + productId;
						if (totalPages > 1) {
					%>
						<%-- 第一頁 / 上一頁 --%>
						<% if (currentPage > 1) { %>
							<a href="<%= baseUrl %>&page=1" style="margin: 0 5px; color: black;">第一頁</a>
							<a href="<%= baseUrl %>&page=<%= currentPage - 1 %>" style="margin: 0 5px; color: black;">上一頁</a>
						<% } %>

						<%-- 分頁號碼 --%>
						<% for (int i = 1; i <= totalPages; i++) {
							if (i == currentPage) { %>
								<span style="margin: 0 5px; font-weight: bold; color: #d48b03;"><%= i %></span>
							<% } else { %>
								<a href="<%= baseUrl %>&page=<%= i %>" style="margin: 0 5px; text-decoration: none; color: #624931;"><%= i %></a>
							<% }
						} %>

						<%-- 下一頁 / 最後一頁 --%>
						<% if (currentPage < totalPages) { %>
							<a href="<%= baseUrl %>&page=<%= currentPage + 1 %>" style="margin: 0 5px; color: black;">下一頁</a>
							<a href="<%= baseUrl %>&page=<%= totalPages %>" style="margin: 0 5px; color: black;">最後一頁</a>
						<% } %>
					<% } %>
				</div>

			</div>

		<%
				con.close();
			} catch (Exception e) {
				out.println("<p style='color:red;'>留言讀取錯誤：" + e.getMessage() + "</p>");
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
	<script>
	function showDescription() {
		document.getElementById("product-description").style.display = "block";
		document.getElementById("product-reviews").style.display = "none";
	}

	function showReviews() {
		document.getElementById("product-description").style.display = "none";
		document.getElementById("product-reviews").style.display = "block";
	}
	
	  const quantityInput = document.getElementById('quantity');
	  const formQuantity = document.getElementById('formQuantity');
	  const minusBtn = document.getElementById('minus');
	  const plusBtn = document.getElementById('plus');

	  minusBtn.addEventListener('click', () => {
		let qty = parseInt(quantityInput.value);
		if (qty > 1) {
		  qty--;
		  quantityInput.value = qty;
		  formQuantity.value = qty;
		}
	  });

	  plusBtn.addEventListener('click', () => {
		let qty = parseInt(quantityInput.value);
		qty++;
		quantityInput.value = qty;
		formQuantity.value = qty;
	  });

	  function submitCartForm() {
		const form = document.getElementById('addToCartForm');
		const data = new URLSearchParams(new FormData(form));

		fetch('addToCart.jsp', {
		  method: 'POST',
		  body: data
		})
		.then(response => response.text())
		.then(text => {
		  // 顯示後端回應訊息
		  const messageDiv = document.getElementById('resultMessage');
		  messageDiv.innerText = text;
		})
		.catch(err => {
		  const messageDiv = document.getElementById('resultMessage');
		  messageDiv.innerText = '❌ 加入購物車失敗：' + err;
		  messageDiv.style.color = 'red';
		});
	  }
	  
	function toggleWishlist(button) {
	  const productId = button.getAttribute("data-product-id");
	  const currentState = button.getAttribute("data-state");

	  console.log("第一個 log - productId:", productId);
	  console.log("第一個 log - currentState:", currentState);

	  // 這裡印 URL，確認變數是不是空字串
	  const url = "add_to_wishlist.jsp?product_id=" + productId + "&action=" + currentState;
	  console.log(url);

	  fetch(url)
		.then(response => response.text())
		.then(msg => {
		  alert(msg);
		  if (currentState === "add") {
			button.setAttribute("data-state", "remove");
			button.innerHTML = '<span class="wishlist-icon">♥</span> 取消追蹤';
		  } else {
			button.setAttribute("data-state", "add");
			button.innerHTML = '<span class="wishlist-icon">♡</span> 加入追蹤清單';
		  }
		})
		.catch(err => {
		  console.error("錯誤：", err);
		  alert("發生錯誤，請稍後再試");
		});
	}

	</script>

	</body>
	</html>

<%
        } // end ResultSet try
    } catch (Exception e) {
        out.print("<p>讀取商品資料錯誤：" + e.getMessage() + "</p>");
    }
%>
