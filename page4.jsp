<%@ page import="java.util.* ,java.sql.* ,java.lang.*,java.io.* " %>
<html>
<head>
    <title>Novels</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://img.freepik.com/premium-photo/texture-old-faded-vintage-paper-beige-retro-background-grunge-paper-with-spots-streaks_213524-157.jpg?w=1060');
            background-size: cover;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #333;
            color: white;
            padding: 10px 0;
            text-align: left;
        }
        .tab-container {
            max-width: 1200px;
            margin: 10px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }
        th {
            background-color: #3c3a38;
            color: #fff;
        }
        tr:hover {
            background-color: #f2f2f2;
        }
        .button-container {
            text-align: center;
            margin-top: 20px;
        }
        .next-button {
            background-color: #333;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
        }
        .next-button:hover {
            background-color: #555;
        }
    </style>
</head>
<body>
    <div class="tab-container">
        <div class="tcontainer">
            <%
            out.println("<h1><center>Half Girl Friend</center></h1>");
                String name=(String)session.getAttribute("user");
                  try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/novels", "root", "123456");
                    String query="select * from halfgirlfriend ";
                    PreparedStatement pst=con.prepareStatement(query);
                    ResultSet rs=pst.executeQuery();  
                    if(rs.next()) {
                       out.println("<table>");
                        
                        out.print("<tr>");
                        do{
                            if(rs.getInt(1) > 2  && rs.getInt(1)< 5) {
                          out.print("<td>");
                          out.println("<p>"+rs.getString("content")+"</p>");
                          out.println("</td>");
                         out.println("</tr>");
                          }
                        }while(rs.next());
                        out.println("</table>");
            %>
            <div class="button-container">
                <a href="page3.jsp" class="next-button">previous</a>
            </div>
         <%
                    } else {
                        out.println("<h3>No records</h3>");
                    }
                    con.close();
                } catch (Exception ex) { 
                    out.println("<h1>"+ex+"</h1>");
                } 
            %>
        </div>
    </div>
</body>
</html>