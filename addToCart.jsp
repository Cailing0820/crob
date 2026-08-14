<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");

// 從 session 拿 account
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

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234")) {

        // 查詢會員 ID
        String getIdSql = "SELECT id FROM data WHERE account = ?";
        try (PreparedStatement getIdStmt = conn.prepareStatement(getIdSql)) {
            getIdStmt.setString(1, account);
            try (ResultSet rs = getIdStmt.executeQuery()) {
                if (rs.next()) {
                    customerId = rs.getInt("id");
                } else {
                    out.print("❌ 帳號不存在！");
                    return;
                }
            }
        }

        String productId = request.getParameter("product_id");
        String quantityStr = request.getParameter("quantity");

        if (productId != null && quantityStr != null) {
            try {
                int quantity = Integer.parseInt(quantityStr);
                if (quantity <= 0) {
                    out.print("❌ 數量不合法！");
                    return;
                }

                // 查詢商品資訊
                String sql = "SELECT price, stock FROM products WHERE product_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, productId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            int price = rs.getInt("price");
                            int stock = rs.getInt("stock");

                            // **庫存為 0 時顯示錯誤訊息**
                            if (stock == 0) {
                                out.print("❌ 庫存為 0，無法購買！");
                                return;
                            }

                            double subtotal = price * quantity;

                            // 查詢購物車是否已有該商品
                            String checkSql = "SELECT quantity FROM cart WHERE id = ? AND product_id = ?";
                            try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
                                checkPs.setInt(1, customerId);
                                checkPs.setString(2, productId);
                                try (ResultSet checkRs = checkPs.executeQuery()) {
                                    if (checkRs.next()) {
                                        int oldQty = checkRs.getInt("quantity");
                                        int newQty = oldQty + quantity;
                                        double newSubtotal = price * newQty;

                                        String updateSql = "UPDATE cart SET quantity = ?, subtotal = ? WHERE id = ? AND product_id = ?";
                                        try (PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
                                            updatePs.setInt(1, newQty);
                                            updatePs.setDouble(2, newSubtotal);
                                            updatePs.setInt(3, customerId);
                                            updatePs.setString(4, productId);
                                            updatePs.executeUpdate();
                                        }

                                        out.print("✅ 數量已更新！");
                                    } else {
                                        String insertSql = "INSERT INTO cart (id, product_id, quantity, subtotal) VALUES (?, ?, ?, ?)";
                                        try (PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
                                            insertPs.setInt(1, customerId);
                                            insertPs.setString(2, productId);
                                            insertPs.setInt(3, quantity);
                                            insertPs.setDouble(4, subtotal);
                                            insertPs.executeUpdate();
                                        }

                                        out.print("✅ 已加入購物車！");
                                    }
                                }
                            }
                        } else {
                            out.print("❌ 找不到商品！");
                        }
                    }
                }
            } catch (NumberFormatException e) {
                out.print("❌ 數量格式錯誤！");
            }
        } else {
            out.print("⚠️ 缺少參數！");
        }
    }
} catch (Exception e) {
    out.print("❌ 系統錯誤：" + e.getMessage());
}
%>