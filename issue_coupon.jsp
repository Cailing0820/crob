<%@page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*"%>

<%
String loginUser = (String) session.getAttribute("account");


request.setCharacterEncoding("UTF-8");

// 取得輸入資料
String couponIdStr = request.getParameter("coupon_id");
String idStr = request.getParameter("id");
String dist_amountStr = request.getParameter("dist_amount");

// 輸入驗證
if (couponIdStr == null || couponIdStr.trim().equals("") ||
    dist_amountStr == null || dist_amountStr.trim().equals("")) {
    out.println("<p>請填寫完整的優惠券資訊（coupon_id 與 dist_amount 必填）！</p>");
    out.println("<a href='admin.jsp'>返回</a>");
    return;
}

// **資料庫連接**
Connection con = null;
PreparedStatement pstmt = null;
String sql = "";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");  // 加載 MySQL 驅動
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop?serverTimezone=UTC", "root", "1234");  // 連接資料庫

    int coupon_id = Integer.parseInt(couponIdStr);
    int dist_amount = Integer.parseInt(dist_amountStr);

    // 如果 idStr 是空白或 null，走不帶 id 的 SQL
    if (idStr == null || idStr.trim().equals("")) {
        sql = "UPDATE coupon2 SET quantity = quantity + ?, remaining = remaining + ? WHERE coupon_id = ?";
        pstmt = con.prepareStatement(sql);
        pstmt.setInt(1, dist_amount);
        pstmt.setInt(2, dist_amount);
        pstmt.setInt(3, coupon_id);
    } else {
        int id = Integer.parseInt(idStr);
        sql = "UPDATE coupon2 SET quantity = quantity + ?, remaining = remaining + ? WHERE coupon_id = ? AND id = ?";
        pstmt = con.prepareStatement(sql);
        pstmt.setInt(1, dist_amount);
        pstmt.setInt(2, dist_amount);
        pstmt.setInt(3, coupon_id);
        pstmt.setInt(4, id);
    }

    int row = pstmt.executeUpdate();
    pstmt.close();

    if (row > 0) {
%>
        <p>✅ 優惠券發放成功！</p>
        <a href="admin.jsp">繼續發放</a>
<%
    } else {
%>
        <p>❌ 發放失敗，請確認優惠券 ID 是否正確！</p>
        <a href="admin.jsp">返回</a>
<%
    }
} catch (NumberFormatException nfe) {
%>
    <p>⚠️ 請確認輸入為正確的數字格式！</p>
    <a href="admin.jsp">返回</a>
<%
} catch (SQLException sqle) {
%>
    <p>資料庫錯誤：<%= sqle.getMessage() %></p>
    <a href="admin.jsp">返回</a>
<%
} finally {
    try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
    try { if (con != null) con.close(); } catch (Exception e) {}
}
%>