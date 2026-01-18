<%@ page import="java.util.*,java.sql.*,javax.servlet.*,javax.servlet.http.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Novel Verse</title>
  
  <!-- CSS Links -->
  <link rel="stylesheet" href="style.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css" crossorigin="anonymous" referrerpolicy="no-referrer" />
  <link rel='stylesheet' href='https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.1.2/css/bootstrap.min.css'>
  <link rel='stylesheet' href='https://use.fontawesome.com/releases/v5.3.1/css/all.css'>

  <style>
    .dropdown-menu {
      display: none;
      position: absolute;
      background-color: #f9f9f9;
      min-width: 160px;
      box-shadow: 0 4px 8px 0 rgba(0,0,0,0.2);
      z-index: 1;
    }

    .dropdown-menu a {
      color: black;
      padding: 12px 16px;
      text-decoration: none;
      display: block;
    }

    .dropdown-menu a:hover {
      background-color: #f1f1f1;
    }

    .dropdown:hover .dropdown-menu {
      display: block;
    }
  </style>
</head>

<body>
  <section>
    <nav>
      <div class="logo">
        <span>NOVEL VERSE</span>
      </div>
      <ul>
        <li><a href="#home">Home</a></li>
        <li><a href="#about">About</a></li>
        <li><a href="#contact">Contact Us</a></li>

        <!-- JSP Session Check -->
        <%
          HttpSession sess = request.getSession(false);
          if (sess != null && sess.getAttribute("user") != null) {
        %>
          <li class="dropdown">
            <a href="#" class="dropbtn"><%= sess.getAttribute("user") %> <i class="fa fa-caret-down"></i></a>
            <div class="dropdown-menu">
              <a href="logout.jsp">Logout</a>
            </div>
          </li>
        <%
          } else {
        %>
          <li><a href="login.jsp">Login</a></li>
        <%
          }
        %>
      </ul>
    </nav>

    <div class="main" id="home">
      <div class="main_tag"><br><br><br><br><br>
        <img src="image/logo (2).png" alt="Novel Verse Logo">
        <h1>Unveil the Secrets Hidden Within the Pages of <br><span> NOVEL VERSE!!</span></h1>
        <h4>Your Gateway to Literary Adventure</h4>
        <a href="slider.html" class="btn btn-success btn-lg custom-btn">Start Reading</a>
      </div>
    </div>
  </section>

  <!-- About -->
  <section>
    <div class="about" id="about">
      <div class="about_image">
        <img src="image/about.png" alt="About Image">
      </div>
      <div class="about_tag">
        <h1 style="color: maroon;">About Us</h1>
        <p>
          Welcome to Novel Verse, where words weave worlds and stories shape souls.
          At Novel Verse, we're passionate about fostering a community of avid readers and writers alike.
          Our mission is to provide a haven for literary exploration, where readers can immerse themselves in captivating tales
          and authors can find inspiration and support...
        </p>
      </div>
    </div>
  </section>

  <!-- Contact -->
  <section>
    <div class="contact" id="contact">
      <h2><span>CONTACT</span> <span>US</span></h2><br>

      <div class="contact_box">
        <div class="contact_card">
          <img src="image/icons8-phone-100.png" alt="Phone Icon">
          <div class="contact_info">
            <h3>Contact Us</h3>
            <p>7702452675 <br> 6304823574</p>
          </div>
        </div>
        <div class="contact_card">
          <img src="image/icons8-email-100.png" alt="Email Icon">
          <div class="contact_info">
            <h3>Email</h3>
            <p>meharunnisashaik2312@gmail.com <br> gayathriputluri@gmail.com</p>
          </div>
        </div>
        <div class="contact_card">
          <img width="100" height="100" src="https://img.icons8.com/clouds/100/map-marker.png" alt="Map Marker Icon"/>
          <div class="contact_info">
            <h3>Address</h3>
            <p>LBRCE <br> Mylavaram</p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Footer -->
  <footer>
    <center>
      <div class="footer-content">
        <h2>Novel Verse</h2>
        <p>Explore the universe within the lines.</p>
        <h3 style="color: maroon;">Developed by</h3>
        <p>SK.Meharunnisa <br>P.Gayathri <br>G.Vishnupriya <br>B.Abhisreshta</p>
      </div>
    </center>
  </footer>

  <!-- jQuery for dropdown toggle -->
  <script src='https://code.jquery.com/jquery-3.3.1.slim.min.js'></script>
  <script>
    $(document).ready(function(){
      $(".dropbtn").click(function(e){
        e.preventDefault();
        $(this).siblings(".dropdown-menu").toggle();
      });
    });
  </script>
</body>
</html>
