<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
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
                    <h2>訂單內容</h2>
                </div>
                <div class="line"></div>
                <div class="purchasefile" style="padding: 0px 5%; line-height: 6px;">
                    <div class="purchasefile1">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold; text-align: left;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;商品資訊</p>
                    </div>
                    <div class="purchasefile2">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">優惠</p>
                    </div>
                    <div class="purchasefile3">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">單件價格</p>
                    </div>
                    <div class="purchasefile4">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;數量</p>
                    </div>
                    <div class="purchasefile5">
                        <p style="color: #835d41; font-size: 15px; font-weight: bold;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;小計</p>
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
							<h2 class="product-remark" style="color: #835d41; font-weight: bold; text-align: center; margin: 0;">$<%= price %></h2>
						</div>
						<div class="purchasefile4">
							<span class="quantity"style="color: #835d41; font-weight: bolder; text-align: center; margin: 0; font-size:25px"><%= quantity %></span>
						</div>
						<div class="purchasefile5">
							<h2 class="subtotal" style="color: #835d41; font-weight: bold; text-align: center; margin: 0;">$<%= subtotal %></h2>
						</div>

					</div>
				<%
					}
					if(!hasData){
				%>
					<p style="padding:10px; color:#888;">購物車目前沒有商品</p>
				<%
					} else {
				%>
					<div style="padding-left: 5%; padding-bottom: 10px;">
						<p style="color: #835d41; font-weight: bold; text-align:right ; margin: 20px 100px 20px 0px;">共 <span id="total-qty"><%= totalQuantity %></span> 件商品</p>
					</div>
				<%
					}
				} catch(Exception e) {
					out.println("發生錯誤：" + e.getMessage());
					e.printStackTrace();
				} finally {
					if(rs != null) try { rs.close(); } catch(Exception e){}
					if(ps != null) try { ps.close(); } catch(Exception e){}
					if(conn != null) try { conn.close(); } catch(Exception e){}
				}
				%>

            </div>

            <div class="container">
                <div class="section">
                    <div class="purchase">
                        <div class="hello" style="padding: 0px 5%; background-color: #fff4e2; line-height: 6px;">
                            <h2>選擇送貨及付款方式</h2>
                        </div>
                        <div class="line"></div>
                        <h2 style="margin: 10px 10px 10px 5%; display: flex; justify-content: space-between;">送貨方式：</h2>
                            <select style="color: #d69f5c; margin: 0px 10px 10px 5%;border: 3px solid #f1dcc1; display: inline-block; font-size: 18px; padding: 10px; width: 300px;">
                                <option value="coupon2">7-11取貨</option>
                            </select>
                        
                        <p style="margin: 10px 5% 10px 5%; color: #ddbd93;">如活動訂單量較大或是有缺貨狀況，寄出時間將不一定，請留意出貨信件，敬請見諒。一般狀況訂單將於下單後隔天寄出(不包含例假日)，寄出後２－３天會送達指定地點，【週末不配送】。</p>
                        <div class="line" style=" width: 90%; margin: 10px 10px 10px 5%;"></div>
                        <p style="margin: 10px 5% 10px 5%; color: #ddbd93;">◆ 若收到商品外箱有明顯破損，可以拒收並錄影存留，當下也請聯絡我們，謝謝</p>
                        <p style="margin: 10px 5% 10px 5%; color: #ddbd93;">◆ 商品到達指定門市後會收到到貨簡訊，請檢查是否有開啟阻擋廣告簡訊功能、手機簡訊容量已滿......等狀況，以免超過取貨時間</p>
                        <p style="margin: 10px 5% 10px 5%; color: #ddbd93;">◆ 由於系統時間誤差，送貨狀態將會在到達門市日更新</p>
                        <p style="margin: 10px 5% 10px 5%; color: #ddbd93;">◆ 1次逾期未取貨者，帳號將會被加入黑名單</p>
                        <h2 style="margin: 10px 10px 10px 5%; display: flex; justify-content: space-between;">付款方式：</h2>
                        <select style="color: #d69f5c; margin: 0px 10px 10px 5%; border: 3px solid #f1dcc1; display: inline-block; font-size: 18px; padding: 10px; width: 300px;">
                            <option value="coupon1">貨到付款</option>
                        </select>
                    </div>
                </div>
            
                <%
				request.setCharacterEncoding("UTF-8");
				customerId = -1;
				int subtotalSum = 0;
				int shippingFee = 80;
				

				try {
					Class.forName("com.mysql.cj.jdbc.Driver");
					conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234");

					// 找出使用者 ID
					String sqlUser = "SELECT id FROM data WHERE account = ?";
					ps = conn.prepareStatement(sqlUser);
					ps.setString(1, account);
					rs = ps.executeQuery();
					if (rs.next()) {
						customerId = rs.getInt("id");
					}
					rs.close();
					ps.close();

					// 撈取購物車資料並計算總小計
					String sqlCart = "SELECT subtotal FROM cart WHERE id = ?";
					ps = conn.prepareStatement(sqlCart);
					ps.setInt(1, customerId);
					rs = ps.executeQuery();
					while (rs.next()) {
						subtotalSum += rs.getInt("subtotal");
					}
					rs.close();
					ps.close();

				} catch(Exception e){
					out.print("<h2>錯誤：" + e.getMessage() + "</h2>");
				} finally {
					if(rs != null) try { rs.close(); } catch(Exception e){}
					if(ps != null) try { ps.close(); } catch(Exception e){}
					if(conn != null) try { conn.close(); } catch(Exception e){}
				}
				int total = subtotalSum + shippingFee;
				%>

				<!-- 顯示訂單資訊區塊 -->
				<div class="section">
					<div class="purchase">
						<div class="hello" style="padding: 0px 5%; background-color: #fff4e2; line-height: 6px;">
							<h2>訂單資訊</h2>
						</div>

						<div class="line"></div>
						<h2 style="margin: 10px 10px 10px 5%; display: flex; justify-content: space-between;">
							<span>小計：</span>
							<span>$<%= subtotalSum %></span>
						</h2>
						<h2 style="margin: 10px 10px 10px 5%; display: flex; justify-content: space-between;">
							<span>運費：</span>
							<span>$<%= shippingFee %></span>
						</h2>
						<form action="submit_order.jsp" method="post">
							<h2 style="margin: 10px 10px 10px 5%; display: flex; justify-content: space-between;">
								<span>使用兌換券：</span>
								<select id="coupon_id" name="coupon_id" style="color: #d69f5c; border: 3px solid #f1dcc1; display: inline-block; font-size: 18px; padding: 10px; width: 300px;">
									<option value="">選擇兌換券</option>
									<%
										PreparedStatement pstmt = null;
										try {
											Class.forName("com.mysql.cj.jdbc.Driver");
											conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234");
											
											String sqlUser = "SELECT id FROM data WHERE account = ?";
											ps = conn.prepareStatement(sqlUser);
											ps.setString(1, account);
											rs = ps.executeQuery();
											if (rs.next()) {
												customerId = rs.getInt("id");
											}
											rs.close();
											ps.close();
											
											
											// 依據使用者撈出可用兌換券
											String sql = "SELECT coupon_id, coupon_item, quantity FROM coupon2 WHERE id = ? AND quantity > 0";
											pstmt = conn.prepareStatement(sql);
											pstmt.setInt(1, customerId);
											rs = pstmt.executeQuery();

											while (rs.next()) {
												String couponId = rs.getString("coupon_id");
												String couponItem = rs.getString("coupon_item");
												int quantity = rs.getInt("quantity");
									%>
												<option value="<%= couponId %>"><%= couponItem %>（剩餘 <%= quantity %> 張）</option>
									<%
											}
										} catch (Exception e) {
											out.println("錯誤：" + e.getMessage());
										} finally {
											if (rs != null) rs.close();
											if (pstmt != null) pstmt.close();
											if (conn != null) conn.close();
										}
									%>
								</select>
							</h2>
						<div class="line" style="width: 90%; margin: 10px 10px 10px 5%;"></div>
						<h2 style="margin: 10px 10px 10px 5%; display: flex; justify-content: space-between;">
							<span>合計：</span>
							<span>$<%= total %></span>
						</h2>
					</div> 
					  <div class="purchase">
						<div class="hello" style="padding: 0px 5%; background-color: #fff4e2; line-height: 6px;">
						  <h2>收件人取貨資料填寫</h2>
						</div>

						<div class="line"></div>

						<!-- 收件人名稱 -->
						<h2 style="margin: 10px 10px 10px 5%;"><label for="recipient" class="sr-only">收件人名稱</label></h2>
						<input type="text" id="recipient" name="recipient" required 
							   style="margin: 10px 5% 10px 5%; color: #d69f5c; border: #f1dcc1 solid 3px; width: 80%; height: 40px;" />
						<p style="margin: 10px 10px 10px 5%;">請填入收件人真實姓名，以確保順利收件</p>

						<!-- 收件人電話 -->
						<h2 style="margin: 10px 10px 10px 5%;"><label for="phone" class="sr-only">收件人電話</label></h2>
						<input type="text" id="phone" name="phone" required 
							   style="margin: 10px 5% 10px 5%; color: #d69f5c; border: #f1dcc1 solid 3px; width: 80%; height: 40px;" />
							   
						<!-- 收件人郵件 -->
						<h2 style="margin: 10px 10px 10px 5%;"><label for="email" class="sr-only">收件人郵件</label></h2>
						<input type="text" id="email" name="email" required 
							   style="margin: 10px 5% 10px 5%; color: #d69f5c; border: #f1dcc1 solid 3px; width: 80%; height: 40px;" />
							   
						<!-- 收件門市 -->
						<h2 style="margin: 10px 10px 10px 5%;"><label for="store" class="sr-only">7-11取貨門市</label></h2>
						<input type="text" id="store" name="store" required 
							   style="margin: 10px 5% 10px 5%; color: #d69f5c; border: #f1dcc1 solid 3px; width: 80%; height: 40px;" />
						<br>
						<br>
					  </div>
					  	<div class="finish-container" style="justify-content: center;">
							<button id="submitBtn" class="finish" style="background-color: #835d41;" type="submit">送出訂單</button>
						</div>
					</form>
					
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
</body>
</html>