<%@ page import="java.io.*,java.sql.*,java.lang.*,javax.servlet.*,javax.servlet.http.*" %>
<%
    // Invalidate the session to logout the user
    session.invalidate();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout</title>
    <script>
        // Function to redirect to home.html after logout
        function redirectToHome() {
            window.location.href = "home.html";
        }
    </script>
</head>
<body>
    <script>
        // Function to display logout message
        redirectToHome();
    </script>
</body>
</html>
