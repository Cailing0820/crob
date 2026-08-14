<%@page contentType="text/html; charset=UTF-8" language="java" import="java.sql.*"%>

<%@ include file="account_check.jspf" %> 

<%
request.setCharacterEncoding("UTF-8");


Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost/shop?serverTimezone=UTC", "root", "1234");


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
String name = "", mail = "", phone = "", birth = "";

PreparedStatement pstmt = con.prepareStatement("SELECT name, mail, phone, birth FROM data WHERE account = ?");
pstmt.setString(1, account);
ResultSet rs = pstmt.executeQuery();
if (rs.next()) {
    name = rs.getString("name");
    mail = rs.getString("mail");
    phone = rs.getString("phone");
    birth = rs.getString("birth");
}
rs.close();
pstmt.close();
con.close();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>編輯會員資料</title>
</head>
<body>
    <h2>修改會員資料</h2>
    <form action="update_account.jsp" method="post">
        <label>姓名：</label>
        <input type="text" name="name" value="<%=name%>" required><br>

        <label>郵電：</label>
        <input type="email" name="mail" value="<%=mail%>" required><br>

        <label>電話：</label>
        <input type="tel" name="phone" value="<%=phone%>" required><br>

        <label>生日：</label>
        <input type="date" name="birth" value="<%=birth%>" required><br>

        <button type="submit">更新資料</button>
    </form>
</body>
</html>