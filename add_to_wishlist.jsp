<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Random" %>
<%@ page import="java.io.PrintWriter" %>

<%
    request.setCharacterEncoding("UTF-8");

    // 先從 session 拿 account
    String account = (String) session.getAttribute("account");
    if (account == null || account.trim().isEmpty()) {
        out.print("請先登入！");
        return;
    }

    int id = -1;  // 會員 id

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop", "root", "1234")) {

            // 先用 account 拿 id
            String getIdSql = "SELECT id FROM data WHERE account = ?";
            try (PreparedStatement getIdStmt = conn.prepareStatement(getIdSql)) {
                getIdStmt.setString(1, account);
                try (ResultSet rs = getIdStmt.executeQuery()) {
                    if (rs.next()) {
                        id = rs.getInt("id");
                    } else {
                        out.print("帳號不存在！");
                        return;
                    }
                }
            }

            // 處理請求參數
            String idParam = request.getParameter("product_id");
            String action = request.getParameter("action");

            if (idParam == null || idParam.trim().isEmpty() || !idParam.matches("\\d+")) {
                out.print("商品 ID 無效！");
                return;
            }

            int productId = Integer.parseInt(idParam.trim());

            // 確認商品是否存在
            String checkSql = "SELECT COUNT(*) FROM products WHERE product_id = ?";
            try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                checkStmt.setInt(1, productId);
                try (ResultSet rs = checkStmt.executeQuery()) {
                    if (rs.next() && rs.getInt(1) == 0) {
                        out.print("商品不存在！");
                        return;
                    }
                }
            }

            if ("add".equals(action)) {
                // 判斷是否已存在
                String existsSql = "SELECT COUNT(*) FROM wishlist WHERE id = ? AND product_id = ?";
                try (PreparedStatement existsStmt = conn.prepareStatement(existsSql)) {
                    existsStmt.setInt(1, id);
                    existsStmt.setInt(2, productId);
                    try (ResultSet rs = existsStmt.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            out.print("已在追蹤清單中！");
                            return;
                        }
                    }
                }

                // 新增追蹤項目
                String sql = "INSERT INTO wishlist (id, product_id, create_time) VALUES (?, ?, NOW())";
                try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                    pstmt.setInt(1, id);
                    pstmt.setInt(2, productId);
                    int rows = pstmt.executeUpdate();
                    out.print(rows > 0 ? "已加入追蹤清單！" : "加入失敗！");
                }

            } else if ("remove".equals(action)) {
                // 刪除追蹤項目
                String sql = "DELETE FROM wishlist WHERE id = ? AND product_id = ?";
                try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                    pstmt.setInt(1, id);
                    pstmt.setInt(2, productId);
                    int rows = pstmt.executeUpdate();
                    out.print(rows > 0 ? "已從追蹤清單移除！" : "移除失敗！");
                }

            } else {
                out.print("無效的操作！");
            }
        }
    } catch (Exception e) {
        e.printStackTrace(new PrintWriter(out));
    }
%>

