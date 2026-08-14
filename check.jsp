<%@page contentType="text/html;charset=utf-8" language="java" import="java.sql.*, javax.servlet.http.*"%> 

<%
request.setCharacterEncoding("UTF-8");

String account = request.getParameter("account");
String pwd = request.getParameter("pwd");

Connection con = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

if (account != null && !account.isEmpty() && pwd != null && !pwd.isEmpty()) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost/shop?serverTimezone=UTC", "root", "1234");

        String sql = "SELECT * FROM data WHERE account = ? AND pwd = ?";
        pstmt = con.prepareStatement(sql);
        pstmt.setString(1, account);
        pstmt.setString(2, pwd);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            session.setAttribute("account", account);
            Cookie userCookie = new Cookie("accountCheck", account);
            userCookie.setMaxAge(60 * 60 * 24 * 7); 
            response.addCookie(userCookie);

            out.println("<script>alert('成功登入會員！');window.location.href='account.jsp';</script>");
        } else {
            sql = "SELECT * FROM admins WHERE username = ? AND password = ?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, account);
            pstmt.setString(2, pwd);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                session.setAttribute("admin", account);
                Cookie adminCookie = new Cookie("adminCheck", account);
                adminCookie.setMaxAge(60 * 60 * 24 * 7);
                response.addCookie(adminCookie);

                out.println("<script>if(confirm('歡迎親愛的管理員！點擊確認跳轉管理首頁，取消返回登入頁面')){window.location.href='admin_home.jsp';}else{window.location.href='login.jsp';}</script>");
            } else {
                out.println("<script>alert('帳號或密碼錯誤，請重新輸入！');window.location.href='login.jsp';</script>");
            }
        }
    } catch (Exception e) {
        out.println("<script>alert('系統錯誤：" + e.getMessage() + "');window.location.href='login.jsp';</script>");
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
        if (con != null) try { con.close(); } catch (Exception e) {}
    }
} else {
    response.sendRedirect("login.jsp");
}
%>