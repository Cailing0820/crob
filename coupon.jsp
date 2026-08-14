<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 
<%@ include file="account_check.jspf" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>coupon</title>
    <style>
        @import url(css/account.css);
        @import url(css/up_and_down.css);
    </style>
<%
    
    String account = (String) session.getAttribute("account");
    String name = null, mail = null, phone = null, birth = null, phone2 = null, address = null;
    out.println(account);
    Connection con = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;
    String sql = "";

    try {
        if (account != null && !account.isEmpty()) {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop?serverTimezone=UTC", "root", "1234");

            // 取得使用者基本資料
            sql = "SELECT * FROM data WHERE account = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, account);
            rs = stmt.executeQuery();

            if (rs.next()) {
                name = rs.getString("name");
                mail = rs.getString("mail");
                phone = rs.getString("phone");
                birth = rs.getString("birth");
                phone2 = rs.getString("phone2");
                address = rs.getString("address");
            }
            rs.close();
            stmt.close();
        } else {
            out.println("尚未登入，無法取得會員資料！");
        }
    } catch (Exception e) {
        out.println("資料庫連接或查詢失敗：" + e.getMessage());
    } finally {
        if (con != null) try { con.close(); } catch (Exception e) {}
    }
%>

<%

	// 初始變數
    String coupon_item = null;
    int remaining_1 = 0;
	int remaining_2 = 0;
	java.sql.Date expiration_date_1 = null;
	java.sql.Date receive_date_1 = null;
	java.sql.Date expiration_date_2 = null;
	java.sql.Date receive_date_2 = null;



    if (account == null) {
        out.println("請先登入！");
    } else {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs2 = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop?serverTimezone=UTC", "root", "1234");

            // 查出登入者的會員 ID
            String getUserIdSQL = "SELECT id FROM data WHERE account = ?";
            pstmt = conn.prepareStatement(getUserIdSQL);
            pstmt.setString(1, account);
            rs2 = pstmt.executeQuery();

            int userId = -1;
            if (rs2.next()) {
                userId = rs2.getInt("id");
            } else {
                out.println("查無會員資料！");
            }
            rs2.close();
            pstmt.close();

            if (userId != -1) {
                // 查詢優惠券
                String couponSQL = "SELECT * FROM coupon2 WHERE id = ?";
                pstmt = conn.prepareStatement(couponSQL);
                pstmt.setInt(1, userId);
                rs2 = pstmt.executeQuery();

                if (rs2.next()) {
                    
                    remaining_1 = rs2.getInt("remaining");
                    expiration_date_1 = rs2.getDate("expiration_date");
                    receive_date_1 = rs2.getDate("receive_date");
				}
				if (rs2.next()) {
                    
                    remaining_2 = rs2.getInt("remaining");
                    expiration_date_2 = rs2.getDate("expiration_date");
                    receive_date_2 = rs2.getDate("receive_date");
				}
			    rs2.close();
                pstmt.close();
			}
        } catch (Exception e) {
            out.println("資料庫錯誤：" + e.getMessage());
        } finally {
            try { if (rs2 != null) rs2.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
		
    }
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
            <h2><%=name%>您好</h2>
                <h2>會員登出</h2>
            </a>
        </div>
        

        <div class="member-center">
            <!-- Tab Navigation -->
            <div class="tabs">
                <button class="tab " data-tab="personal-info" onclick="window.location.href='account.jsp'">個人資訊</button>
                <button class="tab active" data-tab="coupons"onclick="window.location.href='coupon.jsp'">商店兌換券</button>
                <button class="tab" data-tab="purchase_history" onclick="window.location.href='history_order.jsp'">歷史訂單</button>
                <button class="tab" data-tab="follow_list" onclick="window.location.href='wishlist.jsp'">追蹤清單</button>
            </div>

            


    <h2>目前可用優惠券</h2>


               
			
            
                
                <div class="order-tracking">
                    <div class="purchasefile">
                        
                        
                    </div>
             

                <div class="five">
                    <div class="five1">
                        <h2 style="color: #835d41;">獲取日期</h2>
                    </div>
                    <div class="five2">
                        <h2 style="color: #835d41;">兌換券項目</h2>
                    </div>                    
                    <div class="five4">
                        <h2 style="color: #835d41;">到期日</h2>
                    </div>
                    <div class="five5">
                        <h2 style="color: #835d41;">兌換券數量</h2>
                    </div>
                </div>
                <div class="line"></div>
                <div class="five">
                    <div class="five1">
                        <h2 style="color: #835d41;"><%=receive_date_2 %></h2>
                    </div>
                    <div class="five2">
                        <h2 style="color: #835d41;">生日禮兌換券</h2>
                    </div>
                    
                    <div class="five4">
                        <h2 style="color: #835d41;"><%=expiration_date_2%></h2>
                    </div>
                    <div class="five5">
                        <h2 style="color: #835d41;"><%=remaining_2%></h2>
                    </div>
					
                </div>
				
				<div class="five">
                    <div class="five1">
                        <h2 style="color: #835d41;"><%=receive_date_1 %></h2>
                    </div>
                    <div class="five2">
                        <h2 style="color: #835d41;">新會員特殊款餅乾兌換券</h2>
                    </div>
                    
                    <div class="five4">
                        <h2 style="color: #835d41;"><%=expiration_date_1%></h2>
                    </div>
                    <div class="five5">
                        <h2 style="color: #835d41;"><%=remaining_1%></h2>
                    </div>
					
                </div>
                <div class="line"></div>
                <br>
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
    <script src="./js/account.js"></script>
	



</body>
</html>