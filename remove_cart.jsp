<%@ page import="java.sql.*,javax.servlet.*,javax.servlet.http.*" %>
<%@ page pageEncoding="UTF-8" contentType="text/plain; charset=UTF-8" %>
<%
request.setCharacterEncoding("UTF-8");

String account = (String) session.getAttribute("account");
String productIdStr = request.getParameter("product_id");

if(account == null || productIdStr == null || productIdStr.trim().isEmpty()){
    out.print("fail: 資料不完整");
    return;
}

int productId = 0;
int userId = -1;

try {
    productId = Integer.parseInt(productIdStr);
} catch (Exception e) {
    out.print("fail: 參數錯誤");
    return;
}

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop?useSSL=false&serverTimezone=Asia/Taipei", "root", "1234");

    // 查使用者 ID
    String sqlUser = "SELECT id FROM data WHERE account = ?";
    ps = conn.prepareStatement(sqlUser);
    ps.setString(1, account);
    rs = ps.executeQuery();
    if (rs.next()) {
        userId = rs.getInt("id");
    } else {
        out.print("fail: 無此使用者");
        return;
    }
    rs.close();
    ps.close();

    // 刪除購物車商品
    String sqlDelete = "DELETE FROM cart WHERE id = ? AND product_id = ?";
    ps = conn.prepareStatement(sqlDelete);
    ps.setInt(1, userId);
    ps.setInt(2, productId);
    int rows = ps.executeUpdate();

    if (rows > 0) {
        out.print("success");
    } else {
        out.print("fail: 無此商品");
    }

} catch (Exception e) {
    out.print("fail: " + e.getMessage());
} finally {
    if(rs != null) try { rs.close(); } catch(Exception e){}
    if(ps != null) try { ps.close(); } catch(Exception e){}
    if(conn != null) try { conn.close(); } catch(Exception e){}
}
%>
