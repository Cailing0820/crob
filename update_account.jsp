<%@page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*"%>

<%
request.setCharacterEncoding("UTF-8");

String account = (String) session.getAttribute("account");
String name = request.getParameter("name");
String mail = request.getParameter("mail");
String phone = request.getParameter("phone");
String birth = request.getParameter("birth");

Connection con = null;
PreparedStatement pstmt = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost/shop?serverTimezone=UTC", "root", "1234");

    String sql = "UPDATE data SET name=?, mail=?, phone=?, birth=? WHERE account=?";
    pstmt = con.prepareStatement(sql);
    pstmt.setString(1, name);
    pstmt.setString(2, mail);
    pstmt.setString(3, phone);
    pstmt.setString(4, birth);
    pstmt.setString(5, account);

    int row = pstmt.executeUpdate();
    pstmt.close();
    con.close();

    if (row > 0) {
        out.println("<script>alert('資料更新成功！'); window.location.href='account.jsp';</script>");
    } else {
        out.println("<script>alert('更新失敗，請稍後再試！'); window.location.href='account.jsp';</script>");
    }
} catch (Exception e) {
    out.println("<script>alert('系統錯誤：" + e.getMessage() + "'); window.location.href='account.jsp';</script>");
}
%>