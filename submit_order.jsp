<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
request.setCharacterEncoding("UTF-8");

// 取得表單資料
String recipient = request.getParameter("recipient");
String phone = request.getParameter("phone");
String email = request.getParameter("email");
String store = request.getParameter("store");

// 從 session 取得帳號並查 id
String account = (String) session.getAttribute("account");
if (account == null || account.trim().isEmpty()) {
    out.print("請先登入！");
    return;
}

int customerId = -1;

Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234");

    // 先用 account 拿 id
    String getIdSql = "SELECT id FROM data WHERE account = ?";
    pstmt = conn.prepareStatement(getIdSql);
    pstmt.setString(1, account);
    rs = pstmt.executeQuery();
    if (rs.next()) {
        customerId = rs.getInt("id");
    } else {
        out.print("帳號不存在！");
        return;
    }
    rs.close();
    pstmt.close();

    // 1. 計算購物車總價
    String totalSql = "SELECT SUM(subtotal) FROM cart WHERE id = ?";
    pstmt = conn.prepareStatement(totalSql);
    pstmt.setInt(1, customerId);
    rs = pstmt.executeQuery();

    int totalPrice = 0;
    if (rs.next()) {
        totalPrice = rs.getInt(1);
    }
    rs.close();
    pstmt.close();
    
    String cartSql = "SELECT c.product_id, p.name, p.stock "
                   + "FROM cart c JOIN products p ON c.product_id = p.product_id "
                   + "WHERE c.id = ?";
    pstmt = conn.prepareStatement(cartSql);
    pstmt.setInt(1, customerId);
    rs = pstmt.executeQuery();

    while (rs.next()) {
        int stock = rs.getInt("stock");
        if (stock == 0) {
            out.println("商品 [" + rs.getString("name") + "] 庫存為 0，無法下單！");
            return;
        }
    }
    rs.close();
    pstmt.close();

	String couponId = request.getParameter("coupon_id");
	if (couponId == null || couponId.trim().isEmpty()) {
		couponId = null;
	}
	out.println("coupon_id = " + couponId);

    // 2. 新增訂單至 orders 表
    String orderSql = "INSERT INTO `order` (id, totalprice, recipient_name, recipient_phone, recipient_email, receiving_store, coupon_id, order_time) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())";
    pstmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
    pstmt.setInt(1, customerId);
    pstmt.setInt(2, totalPrice);
    pstmt.setString(3, recipient);
    pstmt.setString(4, phone);
    pstmt.setString(5, email);
    pstmt.setString(6, store);
    if (couponId != null) {
        pstmt.setString(7, couponId);
    } else {
        pstmt.setNull(7, java.sql.Types.VARCHAR);
    }

    pstmt.executeUpdate();
    rs = pstmt.getGeneratedKeys();
    int orderId = 0;
    if (rs.next()) {
        orderId = rs.getInt(1);
    }
    rs.close();
    pstmt.close();

    // 3. 查詢購物車明細
    String cartDetailSql = "SELECT c.product_id, p.name, p.price, c.quantity, c.subtotal "
                         + "FROM cart c JOIN products p ON c.product_id = p.product_id "
                         + "WHERE c.id = ?";
    pstmt = conn.prepareStatement(cartDetailSql);
    pstmt.setInt(1, customerId);
    rs = pstmt.executeQuery();

    // 4. 寫入 orders_detail 表
    String detailSql = "INSERT INTO `orders_detail` (order_id, product_id, name, price, quantity, subtotal) VALUES (?, ?, ?, ?, ?, ?)";
    PreparedStatement detailStmt = conn.prepareStatement(detailSql);

    while (rs.next()) {
        detailStmt.setInt(1, orderId);
        detailStmt.setInt(2, rs.getInt("product_id"));
        detailStmt.setString(3, rs.getString("name"));
        detailStmt.setInt(4, rs.getInt("price"));
        detailStmt.setInt(5, rs.getInt("quantity"));
        detailStmt.setInt(6, rs.getInt("subtotal"));
        detailStmt.executeUpdate();
    }

    rs.close();
    pstmt.close();
    detailStmt.close();
    
    if (couponId != null) {
        // 扣除數量
        String updateCouponSql = "UPDATE coupon2 SET quantity = quantity - 1 WHERE id = ? AND coupon_id = ? AND quantity > 0";
        PreparedStatement updateCouponStmt = conn.prepareStatement(updateCouponSql);
        updateCouponStmt.setInt(1, customerId);
        updateCouponStmt.setString(2, couponId);
        int affectedRows = updateCouponStmt.executeUpdate();
        updateCouponStmt.close();

        if (affectedRows == 0) {
            out.println("扣除兌換券失敗，請重試！");
            return;
        }

        // 刪除數量為 0 的兌換券
        String deleteCouponSql = "DELETE FROM coupon2 WHERE id = ? AND coupon_id = ? AND quantity = 0";
        PreparedStatement deleteCouponStmt = conn.prepareStatement(deleteCouponSql);
        deleteCouponStmt.setInt(1, customerId);
        deleteCouponStmt.setString(2, couponId);
        deleteCouponStmt.executeUpdate();
        deleteCouponStmt.close();
    }

    // 5. 清空購物車
    String clearSql = "DELETE FROM cart WHERE id = ?";
    pstmt = conn.prepareStatement(clearSql);
    pstmt.setInt(1, customerId);
    pstmt.executeUpdate();
    pstmt.close();

    // 6. 成功導向
    session.setAttribute("order_id", orderId);
	out.println("<script>alert('訂單完成！'); location.href='order_success.jsp?order_id=" + orderId + "';</script>");

} catch(Exception e) {
    out.println("訂單失敗，請重試<br>");
    out.println("錯誤訊息：" + e.getMessage());
    e.printStackTrace();
} finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
    try { if (conn != null) conn.close(); } catch (Exception e) {}
}
%>