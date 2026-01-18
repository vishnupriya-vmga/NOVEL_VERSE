<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*,javax.servlet.http.*" %>
<html>
<head>
    <title>Register</title>
</head>
<body>
<%
    String uname = request.getParameter("username");
    String pass = request.getParameter("password");
    String email = request.getParameter("email");

    if (uname != null && pass != null && email != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/novels", "root", "Vmga@1234");

            // Insert new user
            String query = "INSERT INTO signup(username, password, email) VALUES(?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, uname);
            pst.setString(2, pass);
            pst.setString(3, email);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                out.println("<h3>Registration successful! <a href='login.jsp'>Login here</a></h3>");
            } else {
                out.println("<h3>Registration failed. Please try again.</h3>");
            }

            con.close();
        } catch (SQLIntegrityConstraintViolationException e) {
            out.println("<h3>Username or Email already exists. <a href='register.jsp'>Try again</a></h3>");
        } catch (Exception e) {
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    } else {
%>
    <h2>Register</h2>
    <form method="post" action="register.jsp">
        Username: <input type="text" name="username" required><br><br>
        Password: <input type="password" name="password" required><br><br>
        Email: <input type="email" name="email" required><br><br>
        <input type="submit" value="Register">
    </form>
<%
    }
%>
</body>
</html>
