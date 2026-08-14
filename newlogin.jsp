<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, javax.servlet.http.*" %>


<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>註冊會員</title>
    <style>
        @import url(css/newlogin.css);
        @import url(css/login.css);
    </style>
</head>
<body>
    <form action="newlogin.jsp" method="post">
    <div class="register-container">
        <img src="image/a2.png" alt="薑餅人圖案">
        <h1>註冊會員</h1>

        <div class="form-group">
            <label for="phone">電話號碼</label>
            <input type="tel" name="phone" id="phone" placeholder="0912345678"
                   pattern="\d{10}" title="請輸入 10 位數字" required>
        </div>

        <div class="form-group">
            <label for="email">電郵</label>
            <input type="email" name="mail" id="mail" placeholder="your-email@gmail.com"
                   pattern="[a-zA-Z0-9._%+-]+@gmail\.com" title="請輸入有效的 Gmail 地址" required>
        </div>

        <div class="form-checkbox">
            <label>
                <input type="checkbox">
                我願意接收最新優惠消息及服務推廣資訊
            </label>
        </div>
        <div class="form-checkbox">
            <label>
                <input type="checkbox" required>
                我同意網站服務條款及隱私權政策
            </label>
        </div>

        <button type="submit" class="btn-next">下一步</button>
    </div>
    </form>
</body>
</html>

<%
if ("POST".equalsIgnoreCase(request.getMethod())) {
    request.setCharacterEncoding("UTF-8");

    String new_phone = request.getParameter("phone");
    String new_mail = request.getParameter("mail");

    if (new_phone != null && !new_phone.isEmpty() && new_mail != null && !new_mail.isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost/shop?serverTimezone=UTC", "root", "1234");

            String checkSql = "SELECT COUNT(*) FROM data WHERE phone = ?";
            PreparedStatement checkStmt = con.prepareStatement(checkSql);
            checkStmt.setString(1, new_phone);
            ResultSet rs = checkStmt.executeQuery();

            int count = 0;
            if (rs.next()) {
                count = rs.getInt(1);
            }

            rs.close();
            checkStmt.close();
            con.close();

            if (count > 0) {
                out.println("<script>alert('電話號碼已被使用，請輸入其他號碼！');history.back();</script>");
            } else {
                session.setAttribute("phone", new_phone);
                session.setAttribute("mail", new_mail);
                response.sendRedirect("newlogin2.jsp?page=2");
            }

        } catch (Exception e) {
            out.println("<script>alert('資料庫查詢失敗：" + e.getMessage() + "');history.back();</script>");
        }
    } else {
        out.println("<script>alert('請填寫所有必填欄位！');history.back();</script>");
    }
}
%>