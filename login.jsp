<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*,javax.servlet.http.*" %>
<html>
<head>
    <title>Login</title>
</head>
<body>
<%
    String uname = request.getParameter("username");
    String pass = request.getParameter("password");

    if (uname != null && pass != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/novels", "root", "Vmga@1234");

            String query = "SELECT * FROM signup WHERE username=? AND password=?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, uname);
            pst.setString(2, pass);

            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // Login success
                session.setAttribute("username", uname);
                session.setAttribute("email", rs.getString("email"));
                response.sendRedirect("home.jsp");
            } else {
                out.println("<h3>Invalid username or password. <a href='login.jsp'>Try again</a></h3>");
            }
            con.close();
        } catch (Exception e) {
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    } else {
%>
    <h2>Login</h2>
    <form method="post" action="login.jsp">
        Username: <input type="text" name="username" required><br><br>
        Password: <input type="password" name="password" required><br><br>
        <input type="submit" value="Login">
    </form>
<%
    }
%>
</body>
</html>
