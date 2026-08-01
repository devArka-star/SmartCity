
<%@page import="oracle.jdbc.OracleConnection"%>
<%--
--%>
<%@page import="java.util.Base64"%>
<%@page import="java.sql.Blob"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link
      href="https://cdn.jsdelivr.net/npm/remixicon@4.3.0/fonts/remixicon.css"
      rel="stylesheet"
    />
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css"
    />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

    <link rel="stylesheet" href="../style/citytravel.css" />
    <title> SmartCity Travel</title>
 
   <%!
          String n,p;
          
      %>
      <%  
            HttpSession ses = request.getSession(false);
            
                
            try
{
            if(ses!=null) 
            {
            
              String v=ses.getAttribute("vpass").toString();
               n=ses.getAttribute("n").toString();
                
               p=ses.getAttribute("pp").toString();   
                
            }
}
catch(Exception ex)
{
    %>
           <script>
                    alert("Session was not created!!!");
                    alert("Redirecting for logging==>>");
                    location.href="http://localhost:8080/WebApplicationMinor/Dynamic/login.jsp";
                </script>
               <%  
}
    %>
  </head>
  <body>

    <nav>
      <div class="nav__header">
        <div class="nav__logo">
          <a href="#" class="logo">Smart<span>City / Traveler</span></a>
        </div>
        <div class="nav__menu__btn" id="menu-btn">
          <i class="ri-menu-line"></i>
        </div>
      </div>
      <ul class="nav__links" id="nav-links">
        <li><a href="#home">Home</a></li>
        <li><a href="#service">About</a></li>
        <li><a href="#destination">Contact</a></li>
        
      </ul>
        
    </nav>
     
       
    <header class="header" id="home">
      <div class="section__container header__container">
        <h1>TRAVELLER<br /><span>FOR LIFE.</span></h1>
        <p>Live your best moments</p>
        <form action="/">
          <div class="input__group">
            
          </div>
          <div class="input__group">
            
          </div>
          <div class="input__group">
            
          </div>
          <div class="input__group">
            
          </div>
        </form>
      </div>
    </header>

    <section class="section__container feature__container" id="service">
      <div class="feature__card">
        <img src="..\images\feature-1.png" alt="feature" />
        <div>
          <h4>Best Destinations</h4>
          <p>Discover the most breathtaking places around the globe.</p>
        </div>
      </div>
      <div class="feature__card">
        <img src="..\images\feature-2.png" alt="feature" />
        <div>
          <h4>Best Price Guaranteed</h4>
          <p>Enjoy unbeatable prices on every trip you book.</p>
        </div>
      </div>
      <div class="feature__card">
        <img src="..\images\feature-3.png" alt="feature" />
        <div>
          <h4>Instant Booking</h4>
          <p>Secure your dream vacation with just a click.</p>
        </div>
      </div>
    </section>

    <section class="destination" id="destination">
      <div class="section__container destination__container">
        <h2 class="section__header">Top Destinations</h2>
        <p class="section__description">
          Find out what are the best destinations in Kolkata
        </p>
        <div class="destination__grid">
          <div class="destination__card">
              <img src="..\images\destination1.jpg" alt="destination" />
            <div class="destination__content"onclick="location.href='../Dynamic/payment.jsp?price=5000&place=Dakshineswar'">Dakshineswar Kali Temple</div>
          </div>
          <div class="destination__card">
              <img src="..\images\destination2.jpg" alt="destination" />
            <div class="destination__content"onclick="location.href='../Dynamic/payment.jsp?price=5000&place=Science City'">Science City</div>
          </div>
          <div class="destination__card">
              <img src="..\images\destination3.jpg" alt="destination" />
            <div class="destination__content" onclick="location.href='../Dynamic/payment.jsp?price=5000&place=Victoria Memorial'">Victoria Memorial</div>
          </div>
        </div>
      </div>
    </section>

    <section class="discount">
      <div class="section__container discount__container">
        <h2>
          Get upto 25% discount<br /><span>by joining us before summer</span>
        </h2>
        <div class="discount__btn">
          <button class="btn"onclick="location.href='../Dynamic/login.jsp'">Join Us</button>
        </div>
      </div>
    </section>

    <section class="section__container package__container" id="package">
      <h2 class="section__header">Featured Packages</h2>
      <p class="section__description">
        We will help you find the trip that's perfect for you!
      </p>
      <div class="package__grid">
        <div class="package__card">
          <img src="..\images\kashmir2.jpg" alt="package" />
          
          <div class="package__card__details">
            <h4>kashmir Tour</h4>
            <h5>(10-01-2025 to 19-01-2025)</h5>
            
            <p>
              Kashmir is known as the "Paradise on Earth" and is a popular tourist destination. It has a wide range of elevations and diverse biogeography.Thousands of Hindu pilgrims visit the holy shrines of Vaishno Devi and Amarnath.Visitors can enjoy skiing, sledge-riding, tobogganing, and river rafting.          
            </p>
            <div>
              <button class="btn"onclick="location.href='../Dynamic/kashmirtour.jsp'">Book Now</button>
              <h3>₹17999</h3>
            </div>
          </div>
        </div>
        <div class="package__card">
          <img src="..\images\meghalaya.jpg" alt="package" />
          <div class="package__card__details">
            <h4>Meghalaya Tour</h4>
            <h5>(01-02-2025 to 10-02-2025)</h5>
            <p>
              Explore Meghalaya, a breathtaking destination with enchanting landscapes,
              vibrant culture, and rich heritage. Nohkalikai the fourth tallest waterfall in the world is a major attraction of this state. Located near Cherrapunjee, it cascades from a height of 1100 feet offering a breathtaking view.
            </p>
            <div>
              <button class="btn"onclick="location.href='../Dynamic/maghalaya.jsp'">Book Now</button>
              <h3>₹19999</h3>
            </div>
          </div>
        </div>
        <div class="package__card">
            <img src="..\images\kolkata2.jpg" alt="package" />
          <div class="package__card__details">
            <h4>Kolkata Tour</h4>
            <h5>(Any Time)10:00 AM - 6:00 PM</h5>
            <p>
              The city's colonial past is reflected in its architecture.Writers' Building and the Victoria Memorial Hall are just some of the many buildings that hark back to a bygone era.It is among the 52 Shakti Peethas in the world. Goddess Kali is deeply revered and Durga Pooja is celebrated in the grandest manner in Kolkata, especially at Kalighat’s Kali temple.
            </p>
            <div>
              <button class="btn" onclick="location.href='../Dynamic/TravelPlaceKolkata.jsp'" >Book Now</button>
              <h3>₹5999</h3>
            </div>
          </div>
        </div>
        <div class="package__card">
          <img src="..\images\derjeeling5.jpg" alt="package" />
          <div class="package__card__details">
            <h4>Darjeeling Tour</h4>
            <h5>(10-02-2025 to 20-02-2025)</h5>
            <p>
              The queen of the hills is a Himalayan city in the Indian state of West Bengal. 
          It is internationally renowned as a tourist destination for its spectacular view of Mt.Kanchandzonga
        and the Darjeeling Himalayan Railway, a UNESCO World Heritage site.
            <div>
              <button class="btn" onclick="location.href='../Dynamic/darjeeling.jsp'">Book Now</button>
              <h3>₹10500</h3>
            </div>
          </div>
      </div>
      <div class="package__card">
        <img src="..\images\pattya1.jpg" alt="package" />
        <div class="package__card__details">
          <h4>Pattaya Tour(International)</h4>
          <h5>(10-01-2025 to 19-01-2025)</h5>
          <p>
            Spend an action-packed day visiting Pattaya and Coral Island (Koh Larn) from Bangkok.
            • Enjoy the gorgeous Pattaya beach…Other attractions in Pattaya include offbeat museums, majestic temples, brutal boxing, breath-taking viewpoints, quirky shopping centers etc.
            <button class="btn" onclick="location.href='../Dynamic/pattayatour.jsp'">Book Now</button>
            <h3>₹49999</h3>
          </div>
        </div>

        <div class="package__card">
          <img src="..\images\swi1.jpg" alt="package" />
          <div class="package__card__details">
            <h4>Switzerland Tour(International)</h4>
            <h5>(01-02-2025 to 10-02-2025)</h5>
            <p>
              Switzerland is known for its snow-capped mountains, crystal-clear lakes, and lush green valleys. 
              Popular mountains include Mt. Titlis, Mt. Pilatus, Jungfraujoch, and Mt. Rigi. 
              Switzerland has many museums, including the Swiss Museum of Transportation, which showcases the history of mobility.
              <button class="btn" onclick="location.href='../Dynamic/swizerland.jsp'">Book Now</button>
              
              <h3>₹100000</h3>
            </div>
          </div>
          <%
                OracleConnection oconn;
                
                DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
                 oconn = 
                    (OracleConnection)
                    DriverManager.getConnection
        ("jdbc:oracle:thin:@localhost:1521:orcl","PARTHA","ARKA");
                 Statement stmt1 = oconn.createStatement();
                 ResultSet ors1=stmt1.executeQuery("SELECT * FROM PRODUCT ");
                 
                 while(ors1.next())
                 {
                     String i , t,p,id ;
                     i=ors1.getString(4);
                     t=ors1.getString(1);
                     p=ors1.getString(3);
                     id=ors1.getString(2);
                     

  %>
          
          <div class="package__card">
           <img src="../product/<%=i%>" alt="">
          <div class="package_card_details">
            <h4><%=t%></h4>
            <p><%=id%></p>
             
              <button class="btn" onclick="location.href='../Dynamic/swizerland.jsp'">Book Now</button>
              
              <h3><%=p%></h3>
            </div>
          </div>
            <% } 
%>
        
        </div>
              
          

  

          
    </section>

    <section class="section__container client__container" id="client">
      <h2 class="section__header">Client Reviews</h2>
      <p class="section__description">
        We have many happy customers who booked holidays with us
      </p>
      <!-- Slider main container -->
      <div class="swiper">
        <!-- Additional required wrapper -->
        <div class="swiper-wrapper">
          <!-- Slides -->
          <div class="swiper-slide">
            <div class="client__card">
              <img src="..\images\review15.jpg" alt="client" />
              <span><i class="ri-double-quotes-l"></i></span>
              <p>
                The instant booking feature is a game-changer. I secured my
                dream vacation to kashmir in minutes!
              </p>
              <h4>Moumita Das</h4>
              <h5>Software Engineer</h5>
            </div>
          </div>
          <div class="swiper-slide">
            <div class="client__card">
              <img src="..\images\review7.jpg" alt="client" />
              <span><i class="ri-double-quotes-l"></i></span>
              <p>
                SmartCity made my vacation planning effortless and enjoyable.
                Their best price guarantee really delivered!
              </p>
              <h4>Sarah Sharma</h4>
              <h5>Marketing Manager</h5>
            </div>
          </div>
          <div class="swiper-slide">
            <div class="client__card">
              <img src="..\images\review11.jpg" alt="client" />
              <span><i class="ri-double-quotes-l"></i></span>
              <p>
                SmartCity offers an unbeatable combination of great prices and
                top customer service. Highly recommended!
              </p>
              <h4>Sudip Ghosh</h4>
              <h5>Financial Analyst</h5>
            </div>
          </div>
          <div class="swiper-slide">
            <div class="client__card">
              <img src="..\images\review10.jpg" alt="client" />
              <span><i class="ri-double-quotes-l"></i></span>
              <p>
                Booking with SmartCity was a breeze. Their user-friendly
                interface and instant confirmation saved me so much time.
              </p>
              <h4>Virat Deshmukh</h4>
              <h5>Bank Manager</h5>
            </div>
          </div>
          <div class="swiper-slide">
            <div class="client__card">
              <img src="..\images\review9.jpg" alt="client" />
              <span><i class="ri-double-quotes-l"></i></span>
              <p>
                From booking to travel, every step was seamless. SmartCity
                truly makes travel dreams come true!
              </p>
              <h4>Suman Roy</h4>
              <h5>Photographer</h5>
            </div>
          </div>
        </div>
        <div class="swiper-pagination"></div>
      </div>
    </section>

    <section class="subscribe">
      <div class="section__container subscribe__container">
        <h2>Subscribe to our newsletter for updates</h2>
        <div>
          <p>For the best recommendation of your. Please subscribe us.</p>
          <form action="/">
            <input type="text" placeholder="Enter Your Email Here" />
            <button class="btn">SUBSCRIBE</button>
          </form>
        </div>
      </div>
    </section>

    <footer>
      <footer class="footer">
      <div class="container">
       <div class="row">
           <div class="footer-col">
             <h4>Company</h4>
             <ul>
              <li><a href="#">home</a></li>
               <li><a href="#">about us</a></li>
               <li><a href="#">our Services</a></li>
               <li><a href="#">privacy policy</a></li>
    
             </ul>
           </div>
           <div class="footer-col">
            <h4>Get help</h4>
            <ul>
              <li><a href="#">ask question</a></li>
              <li><a href="#">terms of use</a></li>
              <li><a href="#">Contact</a></li>
    
            </ul>
          </div>
          <div class="footer-col">
            <h4>Gontact</h4>
            <ul>
              <li><a href="#">+123-456-7896</a></li>
              <li><a href="#">+111-321-7866</a></li>
              <li><a href="#">smartcityofficial@info</a></li>
              <li><a href="#">kolkata,sec-v,india-wb-700105</a></li>
    
            </ul>
          </div>
          <div class="footer-col">
            <h4>Follow us </h4>
            <div class="social-links">
              <a href="#"><i class="fab fa-facebook-f"></i></a>
              <a href="#"><i class="fab fa-twitter"></i></a>
              <a href="#"><i class="fab fa-instagram"></i></a>
    
            </div>  
          </div>
          </div>
       </div> 
    </footer>


    <script src="https://unpkg.com/scrollreveal"></script>
    <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
    <script>
       const menuBtn = document.getElementById("menu-btn");
const navLinks = document.getElementById("nav-links");
const menuBtnIcon = menuBtn.querySelector("i");

menuBtn.addEventListener("click", (e) => {
  navLinks.classList.toggle("open");

  const isOpen = navLinks.classList.contains("open");
  menuBtnIcon.setAttribute("class", isOpen ? "ri-close-line" : "ri-menu-line");
});

navLinks.addEventListener("click", (e) => {
  navLinks.classList.remove("open");
  menuBtnIcon.setAttribute("class", "ri-menu-line");
});

const scrollRevealOption = {
  distance: "50px",
  origin: "bottom",
  duration: 1000,
};

ScrollReveal().reveal(".header__container h1", {
  ...scrollRevealOption,
});
ScrollReveal().reveal(".header__container p", {
  ...scrollRevealOption,
  delay: 500,
});
ScrollReveal().reveal(".header__container form", {
  ...scrollRevealOption,
  delay: 1000,
});

ScrollReveal().reveal(".feature__card", {
  duration: 1000,
  interval: 500,
});

ScrollReveal().reveal(".destination__card", {
  ...scrollRevealOption,
  interval: 500,
});

ScrollReveal().reveal(".package__card", {
  ...scrollRevealOption,
  interval: 500,
});

const swiper = new Swiper(".swiper", {
  slidesPerView: "auto",
  spaceBetween: 20,
  pagination: {
    el: ".swiper-pagination",
  },
});
    </script>
  </body>
</html>
