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
        String orderIdStr = request.getParameter("order_id");
        if (orderIdStr == null || orderIdStr.isEmpty()) {
            orderIdStr = (String) session.getAttribute("order_id");
        }

        int orderId = -1;
        String recipient = "", phone = "", email = "", store = "", couponId = "", couponItem = "", orderTime = "";
        int totalPrice = 0;

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        if (orderIdStr == null || orderIdStr.isEmpty()) {
            out.println("未提供訂單編號！");
        } else {
            try {
                orderId = Integer.parseInt(orderIdStr);

                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234");

                // 查詢訂單資訊
                String orderSql = "SELECT o.*, c.coupon_item FROM `order` o LEFT JOIN coupon2 c ON o.id = c.id AND o.coupon_id = c.coupon_id WHERE o.order_id = ?";
                pstmt = conn.prepareStatement(orderSql);
                pstmt.setInt(1, orderId);
                rs = pstmt.executeQuery();

                if (rs.next()) {
                    recipient = rs.getString("recipient_name");
                    phone = rs.getString("recipient_phone");
                    email = rs.getString("recipient_email");
                    store = rs.getString("receiving_store");
                    couponId = rs.getString("coupon_id");
                    couponItem = rs.getString("coupon_item");
                    totalPrice = rs.getInt("totalprice");
                    orderTime = rs.getString("order_time");
                } else {
                    out.println("找不到該訂單！");
                }

                rs.close();
                pstmt.close();
            } catch (Exception e) {
                out.println("錯誤：" + e.getMessage());
            }
        }
    %>

    <div class="purchase">
        <div class="hello" style="padding: 0px 45%; background-color: #fff4e2;">
            <h2 style=" line-height: 6px;">訂單明細</h2>
        </div>

        <div class="line"></div>

        <% if (orderId != -1) { %>
        <div style="padding: 0px 40%;" >
            <h3 style="color: #835d41; font-weight: bold;"><span>訂單編號：</span><span><%= orderId %></span></h3>
            <h3 style="color: #835d41; font-weight: bold;">訂購時間：<%= orderTime %></h3>
            <h3 style="color: #835d41; font-weight: bold;">收件人：<%= recipient %></h3>
            <h3 style="color: #835d41; font-weight: bold;">電話：<%= phone %></h3>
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
                    try {
                        String detailSql = "SELECT product_id, name, price, quantity, subtotal FROM orders_detail WHERE order_id = ?";
                        pstmt = conn.prepareStatement(detailSql);
                        pstmt.setInt(1, orderId);
                        rs = pstmt.executeQuery();

                        while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getInt("price") %></td>
                    <td><%= rs.getInt("quantity") %></td>
                    <td><%= rs.getInt("subtotal") %></td>
                </tr>
                <%
                        }
                        rs.close();
                        pstmt.close();
                    } catch (Exception e) {
                        out.println("錯誤：" + e.getMessage());
                    }
                %>
            </table>

            <h3>總金額：<%= totalPrice %> 元</h3>

            <% 
                try {
                    String updateStockSql = "UPDATE products SET stock = stock - ? WHERE product_id = ? AND stock >= ?";
                    PreparedStatement updateStockStmt = conn.prepareStatement(updateStockSql);

                    String cartDetailSql = "SELECT product_id, quantity FROM orders_detail WHERE order_id = ?";
                    pstmt = conn.prepareStatement(cartDetailSql);
                    pstmt.setInt(1, orderId);
                    rs = pstmt.executeQuery();

                    while (rs.next()) {
                        int productId = rs.getInt("product_id");
                        int quantity = rs.getInt("quantity");

                        updateStockStmt.setInt(1, quantity);
                        updateStockStmt.setInt(2, productId);
                        updateStockStmt.setInt(3, quantity);
                        updateStockStmt.executeUpdate();
                    }

                    updateStockStmt.close();
                    rs.close();
                    pstmt.close();
                } catch (Exception e) {
                    out.println("庫存更新失敗：" + e.getMessage());
                }
            %>
        </div>
        <% } %>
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