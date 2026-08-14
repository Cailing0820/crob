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
    <%String name = "", mail = "", phone = "", birth = "";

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
        <button class="tab active" data-tab="personal-info" style="max-width: 150px; margin-right: -800px; font-size: 18px;" onclick="window.location.href='edit_account.jsp'"
>編輯個人資訊</button>
        <a href="account_logout.jsp">
            <h2>會員登出</h2>
        </a>

    </div>
        

        <div class="member-center">
            <!-- Tab Navigation -->
            <div class="tabs">
                <button class="tab active" data-tab="personal-info" onclick="window.location.href='account.jsp'">個人資訊</button>
                <button class="tab" data-tab="coupons"onclick="window.location.href='coupon.jsp'">商店兌換券</button>
                <button class="tab" data-tab="purchase_history" onclick="window.location.href='history_order.jsp'">歷史訂單</button>
                <button class="tab" data-tab="follow_list" onclick="window.location.href='wishlist.jsp'">追蹤清單</button>
            </div>

            <!--info-->
            <div class="info">
                <div class="client">
                    <img src="image/client.png" alt="client Picture" class="client-pic" />
                    <h2><%=account%></h2>
                    <p>薑餅會員</p>
                </div>
                
            
                <!-- Main Content -->
                <div class="content">
                    <!-- Membership Upgrade Section -->
                    <div class="purchase">
                    <h2 style="color: #d69f5c; margin: 10px;">會員資料</h2>
                    <div class="line"></div>
                            <br>
                        <p id="memberName"><strong>&nbsp;&nbsp;&nbsp;&nbsp;姓名:</strong><%=name%></p>
                        <p id="memberEmail"><strong>&nbsp;&nbsp;&nbsp;&nbsp;郵電:</strong> <%=mail%></p>
                        <p id="memberPhone"><strong>&nbsp;&nbsp;&nbsp;&nbsp;電話:</strong> <%=phone%></p>
                        <p id="memberBirthday"><strong>&nbsp;&nbsp;&nbsp;&nbsp;生日:</strong> <%=birth%></p>
                    <br>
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
    <script src="./js/account.js"></script>

</body>
</html>
