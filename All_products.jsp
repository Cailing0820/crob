<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>

<%
    ResultSet rsCategories = null;
    ResultSet rsProducts = null;
    PreparedStatement pstmtCategories = null;
    PreparedStatement pstmtProducts = null;

    try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234")) {

        // 基本查詢
        String query = "SELECT product_id, name, price, image_url, image_url2, created_date, stock FROM products";
        
        // 取得分類參數
        String categoryFilter = request.getParameter("category");
        boolean hasCategory = (categoryFilter != null && !categoryFilter.equals("all"));
        if (hasCategory) {
            query += " WHERE category = ?";
        }
        
        // 取得排序參數
        String sortOrder = request.getParameter("sort");
        if (sortOrder != null) {
            switch (sortOrder) {
                case "newest":
                    query += " ORDER BY created_date DESC"; 
                    break;
                case "oldest":
                    query += " ORDER BY created_date ASC"; 
                    break;
                case "price-high":
                    query += " ORDER BY price DESC"; 
                    break;
                case "price-low":
                    query += " ORDER BY price ASC"; 
                    break;
                default:
                    query += " ORDER BY product_id ASC"; 
            }
        } else {
            query += " ORDER BY product_id ASC";
        }
        
        pstmtProducts = conn.prepareStatement(query);
        if (hasCategory) {
            pstmtProducts.setString(1, categoryFilter.replace("_", " "));
        }
        rsProducts = pstmtProducts.executeQuery();      

        pstmtCategories = conn.prepareStatement("SELECT DISTINCT category FROM products ORDER BY category");
        rsCategories = pstmtCategories.executeQuery();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All_products</title>
    <style>
        @import url(css/All_products.css);
        @import url(css/up_and_down.css);
    </style>
</head>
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
        <!-- 搜尋欄 -->
        <form class="search-bar" action="search_results.jsp" method="get">
            <input type="text" name="query" placeholder="搜尋商品…" required />
            <button type="submit">搜尋</button>
        </form>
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

    <!-- 整個頁面的容器 -->
    <div class="container" id="pagehead">
        <aside class="sidebar">
            <h2>全部商品</h2>
            <!-- 按鈕依照自訂順序 -->
            <button onclick="window.location.href='All_products.jsp'">所有商品</button>
            <button data-category="節日限定">節日限定</button>
            <button data-category="經典">經典</button>
            <% List<String> otherCategories = new ArrayList<>(); %>
            <% while (rsCategories.next()) { 
                   String category = rsCategories.getString("category"); 
                   if (!category.equals("節日限定") && !category.equals("經典") && !category.equals("特殊")) {
                       otherCategories.add(category);
                   }
               } 
            %>
            <% for (String category : otherCategories) { %>
                <button data-category="<%= category %>"><%= category %></button>
            <% } %>
            <button data-category="特殊">特殊</button>
        </aside>

        <!-- 右側圖片區域 -->
        <div class="dropdown-container">
            <label for="sort-options"></label>
            <select id="sort-options">
                <option value="" disabled selected>商品排序</option>
                <option value="newest">上架時間：由新到舊</option>
                <option value="oldest">上架時間：由舊到新</option>
                <option value="price-high">價格：由高至低</option>
                <option value="price-low">價格：由低至高</option>
            </select>
        </div>

        <main class="image-gallery">
<% while (rsProducts.next()) { %>
    <div class="item" data-date="<%= rsProducts.getString("created_date") %>" 
         onclick="goToProductPage(<%= rsProducts.getInt("product_id") %>)">
        <img class="default" src="<%= rsProducts.getString("image_url") %>" alt="<%= rsProducts.getString("name") %>">
        <img class="hover" src="<%= rsProducts.getString("image_url2") %>" alt="<%= rsProducts.getString("name") %>">
        <p><%= rsProducts.getString("name") %></p>
        <span class="price">NT$<%= rsProducts.getInt("price") %> 庫存: <%= rsProducts.getInt("stock") %> 個</span>
    </div>
<% } %>
        </main>
    </div><!-- 整個頁面的容器 -->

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
            <p style="color: white;">客服信箱：cookierun@gmail.com</p>
        </div>
    </footer>

    <!-- 正確的 JavaScript 引入方式 -->
    <script src="js/All_products.js"></script>
</body>
</html>
<%
    } catch (SQLException e) {
        out.print("<p>資料庫錯誤：" + e.getMessage() + "</p>");
    } finally {
        if (rsCategories != null) try { rsCategories.close(); } catch (SQLException e) { }
        if (rsProducts != null) try { rsProducts.close(); } catch (SQLException e) { }
        if (pstmtCategories != null) try { pstmtCategories.close(); } catch (SQLException e) { }
        if (pstmtProducts != null) try { pstmtProducts.close(); } catch (SQLException e) { }
    }
%>