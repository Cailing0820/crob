<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*, java.io.PrintWriter" %>
<%@ include file="account_check.jspf" %>  
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>cart</title>
    <style>
        @import url(css/cart.css);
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
        <div id="cart">
            <div class="purchase">
                <div class="hello" style="padding: 0px 5%; background-color: #fff4e2; line-height: 6px;">
                    <h2>購物車</h2>
                </div>
                <div class="line"></div>
                <div class="purchasefile" style="padding: 0px 5%; line-height: 6px;">
                    <div class="purchasefile1">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold; text-align: left;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;商品資訊</p>
                    </div>
                    <div class="purchasefile2">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">優惠</p>
                    </div>
                    <div class="purchasefile3">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">單件價格</p>
                    </div>
                    <div class="purchasefile4">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;數量</p>
                    </div>
                    <div class="purchasefile5">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;小計</p>
                    </div>
					<div class="purchasefile5">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;移除商品</p>
                    </div>
                </div>

                <div class="line"></div>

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
					int customerId = -1;
					Connection conn = null;
					PreparedStatement ps = null;
					ResultSet rs = null;

					try {
						Class.forName("com.mysql.cj.jdbc.Driver");
						conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234");

						// 取得 user id
						String userSql = "SELECT id FROM data WHERE account = ?";
						ps = conn.prepareStatement(userSql);
						ps.setString(1, account);
						rs = ps.executeQuery();

						if (rs.next()) {
							customerId = rs.getInt("id");
						} else {
							out.print("找不到使用者！");
							return;
						}

						rs.close();
						ps.close();

						// 查詢購物車內容
						String sql = "SELECT c.quantity, c.subtotal, p.product_id, p.name, p.price, p.image_url, p.image_alt " +
									 "FROM cart c JOIN products p ON c.product_id = p.product_id " +
									 "WHERE c.id = ?";
						ps = conn.prepareStatement(sql);
						ps.setInt(1, customerId);
						rs = ps.executeQuery();

						boolean hasData = false;
						int totalQuantity = 0;

						while (rs.next()) {
							hasData = true;
							int productId = rs.getInt("product_id");
							int quantity = rs.getInt("quantity");
							int subtotal = rs.getInt("subtotal");
							String name = rs.getString("name");
							int price = rs.getInt("price");
							String imageUrl = rs.getString("image_url");
							String imageAlt = rs.getString("image_alt");

							totalQuantity += quantity;
							// 在這裡寫 HTML 輸出
				%>
					<div class="purchasefile"data-product-id="<%= productId %>">
						<div class="purchasefile1">
							<img src="<%= imageUrl %>" alt="<%= imageAlt %>" style="width: 200px;" class="product-image" />
							<h2 class="product-name" style="color: #835d41; font-weight: bold;"><%= name %></h2>
						</div>
						<div class="purchasefile2">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp</p>
						</div>
						<div class="purchasefile3">
							<h2 class="product-remark" style="color: #835d41; font-weight: bold; text-align: center; margin: 0;">&nbsp;&nbsp;$<%= price %></h2>
						</div>
						<div class="purchasefile4">
							<div class="quantity-controls">
								<button type="button" class="btn-minus" onclick="updateQuantity(this, -1)">-</button>
								<span class="quantity"><%= quantity %></span>
								<button type="button" class="btn-plus" onclick="updateQuantity(this, 1)">+</button>
							</div>
						</div>
						<div class="purchasefile5">
							<h2 class="subtotal" style="color: #835d41; font-weight: bold; text-align: center; margin: 0;">&nbsp;&nbsp;&nbsp;&nbsp;$<%= subtotal %></h2>
						</div>
						<!-- 其他區塊 -->
						<div >
							<button class="btn-remove" onclick="removeFromCart(<%= productId %>, this)">❌</button>
						</div>

					</div>
				<%
						}

						if (!hasData) {
				%>
							<p style="color: #835d41; font-weight: bold; text-align: center; margin: 20px;">購物車是空的！</p>
							<script>
								document.addEventListener("DOMContentLoaded", function () {
									const btn = document.querySelector(".finish");
									if (btn) {
										btn.disabled = true;
										btn.style.opacity = 0.5;
										btn.title = "購物車為空，無法結帳";
										btn.style.cursor = "not-allowed";
									}
								});
							</script>
				<%
						}

					} catch (Exception e) {
						out.print("錯誤：" + e.getMessage());
						e.printStackTrace(new PrintWriter(out));
					} finally {
						try {
							if (rs != null) rs.close();
							if (ps != null) ps.close();
							if (conn != null) conn.close();
						} catch (Exception e) {
							out.print("關閉資源時發生錯誤：" + e.getMessage());
						}
					}
				%>
              <br>
                <div class="finish-container">
                    <button class="finish" onclick="showCart2(event)">訂單結帳</button>
                </div>
            </div>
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


    <script src="./js/cart.js"></script>
	<script>
	function updateQuantity(button, change) {
    const quantitySpan = button.parentElement.querySelector(".quantity");
    let currentQty = parseInt(quantitySpan.innerText);
    let newQty = currentQty + change;
    if (newQty < 1) return;

    const purchasefileDiv = button.closest(".purchasefile");
    const productId = purchasefileDiv.getAttribute("data-product-id");
    const price = parseInt(purchasefileDiv.querySelector(".purchasefile3 h2").innerText.replace('$', ''));

    fetch('/crob/updateCart.jsp', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'product_id=' + encodeURIComponent(productId) + '&quantity=' + newQty
    })
    .then(response => response.text())
    .then(data => {
        if (data.trim() === 'success') {
            quantitySpan.innerText = newQty;
            const subtotalElem = purchasefileDiv.querySelector('.subtotal');
            if (subtotalElem) {
                subtotalElem.innerText = '$' + (price * newQty);
            }
            updateTotalQuantity();
        } else {
            alert("更新失敗，原因：" + data);
        }
    })
    .catch(() => alert("更新失敗，請稍後再試"));
	}

	function updateTotalQuantity() {
		let total = 0;
		document.querySelectorAll('.quantity').forEach(span => {
			total += parseInt(span.innerText);
		});
		const totalQtyElem = document.getElementById('total-qty');
		if (totalQtyElem) {
			totalQtyElem.innerText = total;
		}
	}

	function showCart2(e) {
		e.preventDefault();
		const btn = e.currentTarget;
		if (btn.disabled) return;
		window.location.href = 'buy.jsp';
	}

	function removeFromCart(productId, button) {
		if (!confirm("確定要從購物車移除這項商品嗎？")) return;

		fetch('remove_cart.jsp?product_id=' + productId)
			.then(response => response.text())
			.then(result => {
				if (result.trim() === 'success') {
					const itemDiv = button.closest('.purchasefile');
					if (itemDiv) itemDiv.remove();
					checkCartEmpty(); // 移除後檢查購物車是否為空
				} else {
					alert('移除失敗：' + result);
				}
			})
			.catch(error => {
				alert('發生錯誤：' + error);
			});
	}

	function checkCartEmpty() {
		const cartItems = document.querySelectorAll('.purchasefile[data-product-id]');
		const finishButton = document.querySelector('.finish');
		if (cartItems.length === 0 && finishButton) {
			finishButton.disabled = true;
			finishButton.style.opacity = 0.5;
			finishButton.title = "購物車為空，無法結帳";
			finishButton.style.cursor = "not-allowed";
		}
}

	</script>

</body>
</html>