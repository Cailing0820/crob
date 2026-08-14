<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %> 


<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>註冊會員 - 第二步</title>
    <style>
        @import url(css/newlogin2.css);
    </style>
</head>
<body>

    <div class="register-container">
        <img src="image/a2.png" alt="薑餅人圖案">
        <h1>填寫個人資訊</h1>
        <p style="text-align: center;">請輸入你的個人資料！(所有欄位皆必填)</p>
        <form action="newlogin2.jsp" method="post">

            <div class="form-group">
                <label for="username">帳號</label>
                <input type="text" name="account" id="account" placeholder="請輸入帳號" required>
            </div>

            <div class="form-group">
                <label for="password">密碼</label>
                <input type="password" name="pwd" id="pwd" placeholder="請輸入密碼" required>
            </div>

            <div class="form-group">
                <label for="name">用戶名</label>
                <input type="text" name="name" id="name" placeholder="請輸入用戶名" required>
            </div>


     <!-- 出生日期 -->
<div class="form-group">
    <label id="birth" for="birthday">生日</label>
    <div class="birthday-inputs">
        <select id="year" name="year">
            <option value="">年</option>
        </select>
        <select id="month" name="month">
            <option value="">月</option>
        </select>
        <select id="day" name="day">
            <option value="">日</option>
        </select>
    </div>
</div>


<script>
    // 產生年選項
    const yearSelect = document.getElementById("year");
    const currentYear = new Date().getFullYear();
    for (let i = currentYear; i >= 1900; i--) {
        const option = document.createElement("option");
        option.value = i;
        option.text = i;
        yearSelect.add(option);
    }

    // 產生月選項
    const monthSelect = document.getElementById("month");
    for (let i = 1; i <= 12; i++) {
        const option = document.createElement("option");
        option.value = i;
        option.text = i;
        monthSelect.add(option);
    }

    // 產生日選項
    const daySelect = document.getElementById("day");
    for (let i = 1; i <= 31; i++) {
        const option = document.createElement("option");
        option.value = i;
        option.text = i;
        daySelect.add(option);
    }
</script>



            <!-- 完成註冊按鈕 -->
            <button type="submit" class="btn-next">完成註冊</button>
        </form>
    </div>
</body>
</html>
<%
if ("POST".equalsIgnoreCase(request.getMethod())) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost/shop?serverTimezone=UTC", "root", "1234");
        request.setCharacterEncoding("UTF-8");

        String new_phone = (String) session.getAttribute("phone");
        String new_mail = (String) session.getAttribute("mail");

        String new_account = request.getParameter("account");
        String new_pwd = request.getParameter("pwd");
        String new_name = request.getParameter("name"); 
        String new_year = request.getParameter("year");
        String new_month = request.getParameter("month");
        String new_day = request.getParameter("day");

        String new_birth = null;
        if (new_year != null && !new_year.isEmpty() && new_month != null && !new_month.isEmpty() && new_day != null && !new_day.isEmpty()) {
            new_birth = new_year + "-" + (new_month.length() == 1 ? "0" + new_month : new_month) + "-" + (new_day.length() == 1 ? "0" + new_day : new_day);
        }

        if (new_account != null && new_pwd != null && new_name != null && new_birth != null && new_phone != null && new_mail != null) {
            String checkUserSql = "SELECT COUNT(*) FROM data WHERE account = ? UNION SELECT COUNT(*) FROM admins WHERE username = ?";
            PreparedStatement checkStmt = con.prepareStatement(checkUserSql);
            checkStmt.setString(1, new_account);
            checkStmt.setString(2, new_account);
            ResultSet rs = checkStmt.executeQuery();

            int count = 0;
            while (rs.next()) {
                count += rs.getInt(1);
            }
            rs.close();
            checkStmt.close();

            if (count > 0) {
                out.println("<script>alert('用戶名已存在，請選擇其他名稱！');history.back();</script>");
            } else {
                String sql = "INSERT INTO data (account, pwd, name, birth, phone, mail) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement pstmt = con.prepareStatement(sql);
                pstmt.setString(1, new_account);
                pstmt.setString(2, new_pwd);
                pstmt.setString(3, new_name);
                if (new_birth != null) {
                    pstmt.setDate(4, java.sql.Date.valueOf(new_birth));
                } else {
                    pstmt.setNull(4, java.sql.Types.DATE);
                }
                pstmt.setString(5, new_phone);
                pstmt.setString(6, new_mail);

                pstmt.executeUpdate();
                pstmt.close();
                out.println("<script>alert('註冊成功！請重新登入');window.location.href='login.jsp';</script>");
            }
        } else {
            out.println("<script>alert('請填寫所有必填欄位！');history.back();</script>");
        }

        con.close();
    } catch (Exception e) {
        e.printStackTrace();
        out.println("註冊過程發生錯誤：" + e.getMessage());
    }
}
%>



