<%@ page import="java.sql.*,javax.sql.*,javax.naming.*,javax.servlet.*,javax.servlet.http.*" %>
<%@ page pageEncoding="UTF-8" contentType="text/plain; charset=UTF-8" %>
<%
request.setCharacterEncoding("UTF-8");
response.setContentType("text/plain;charset=UTF-8");

String productIdStr = request.getParameter("product_id");
String quantityStr = request.getParameter("quantity");

if(productIdStr == null || quantityStr == null){
    out.print("fail: 參數不足");
    return;
}

int productId = 0;
int quantity = 0;
try {
    productId = Integer.parseInt(productIdStr);
    quantity = Integer.parseInt(quantityStr);
    if(quantity < 1) quantity = 1;
} catch(Exception e) {
    out.print("fail: 參數格式錯誤");
    return;
}

String account = (String) session.getAttribute("account");
if (account == null || account.trim().isEmpty()) {
    out.print("fail: 尚未登入");
    return;
}

int customerId = -1;

// 資料庫連線參數
String jdbcURL = "jdbc:mysql://localhost:3306/shop?useSSL=false&serverTimezone=Asia/Taipei&useUnicode=true&characterEncoding=UTF-8";
String dbUser = "root";
String dbPass = "1234";

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(jdbcURL, dbUser, dbPass);

    // 取得使用者 ID
    String userSql = "SELECT id FROM data WHERE account = ?";
    ps = conn.prepareStatement(userSql);
    ps.setString(1, account);
    rs = ps.executeQuery();
    if (rs.next()) {
        customerId = rs.getInt("id");
    } else {
        out.print("fail: 使用者不存在");
        return;
    }
    rs.close();
    ps.close();

    // 查商品價格
    String sqlPrice = "SELECT price FROM products WHERE product_id = ?";
    ps = conn.prepareStatement(sqlPrice);
    ps.setInt(1, productId);
    rs = ps.executeQuery();

    if(!rs.next()) {
        out.print("fail: 商品不存在");
        return;
    }
    int price = rs.getInt("price");
    rs.close();
    ps.close();

    // 更新購物車
    String sqlUpdate = "UPDATE cart SET quantity = ?, subtotal = ? * ? WHERE id = ? AND product_id = ?";
    ps = conn.prepareStatement(sqlUpdate);
    ps.setInt(1, quantity);
    ps.setInt(2, quantity);
    ps.setInt(3, price);
    ps.setInt(4, customerId);
    ps.setInt(5, productId);

    int rows = ps.executeUpdate();
    if(rows > 0){
        out.print("success");
    } else {
        out.print("fail: 更新失敗");
    }
} catch(Exception e){
    out.print("fail: " + e.getMessage());
} finally {
    if(rs != null) try { rs.close(); } catch(Exception e){}
    if(ps != null) try { ps.close(); } catch(Exception e){}
    if(conn != null) try { conn.close(); } catch(Exception e){}
}
%>
