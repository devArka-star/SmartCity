<%-- 
    Document   : homerent
    Created on : 10 Jan, 2025, 1:35:55 AM
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-compatible" content="IE=edge">
        <meta name="viewport" content+"width=device-width,initial-scale=1.0">
        <title>Responsive House Rent Website</title>
        <!--Link to css-->
        <link rel="stylesheet" href="..\style\homeRent.css">
        <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
        <!--Box Icons-->
            <link rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/boxicons@latest/css/boxicons.min.css">
            
  <%!
          String n,p,pid;
          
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
                pid=ses.getAttribute("pid").toString();  
                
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
        <!--Navbar-->
        <header>
            <div class="nav container">
                <!--Logo-->
                <a href="index.html" class="logo"><img src="..\images\SAVE_20240927_024610-removebg-preview.png"></i></a>
                <!-- Menu Icon -->
                <input type="checkbox" name="" id="menu">
                <label for="menu" <i class='bx bx-menu' id="menu-icon"></i>></label>
                <!-- Nav List -->
                <ul class="navbar">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#about">About Us</a></li>
                    <li><a href="#services">Servies</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul> 
                    <!-- Log In Button -->
                     <a href="login.html" class="btn">Log In</a>
            </div>

        </header>
        <!--Home-->
        <section class="home container" id="home">
            <div class="home-text">
                <h1>Find Your Next<br>Perfect Place To <br>Live.</h1>
                <a href="sign-up.html" class="btn">Sign Up</a>
            </div>
        </section>
        <!--About-->
        <section class="about container" id="about">
            <div class="about-img">
                <img src="..\images\pic2.jpg" alt="">
            </div>
            <div class="about-text">
                <span>About Us</span>
                <h2>We Provide The Best<br>Property For you !</h2>
                <p>Apartment searching can be easy right now — it’s an opportunity for them to upgrade their life. SmartCity will be thrilled to find a better location, a better price, better amenities, or even a better landlord.</p>

                <p>
                    Amazing 1 bedroom, 1 bathroom house in Bloomingdale. Amenities included: balcony, central air, central heat, deck, updated bathroom, storage, washer dryer, and laundry in building.
                    Utilities included: cable, electricity and gas. Is not pet friendly. Please submit the form on this page or contact Us 312-899-8001 to learn more. 
                   This property is managed with Avail landlord software.
                    
                </p>
                
                <a href="#" class="btn">Learn More</a>
            </div>
        </section>
        <!--sales-->
        <section class="sales container" id="sales">
            <!--Box 1-->
            <div class="box">
                <i class='bx bx-user' ></i>
                <h3>Make Your Dream True</h3>
                <p>Buy Your Own Flat And House in  Reasonable Pricepoint on SmartCity  </p>
            </div>
            <!--Box 2-->
            <div class="box">
                <i class='bx bx-desktop' ></i>
                <h3>Start Your Membership</h3>
                <p>We Have Gold and Platinum Membership For Our Users , That Membership Provides Some Premium Facilities And Extra Discount . </p>
            </div>
            <!--Box 3-->
            <div class="box">
                <i class='bx bx-home-alt' ></i>
                <h3>Enjoy Your New Home</h3>
                <p>Enjoy Your New Home ..
                    Best Price with Best Location were Provide by SmartCity.
                </p>
            </div>
        </section>
        
        <!--properties-->
        
        
            <div class="container">
                
                <h4 class="heading">Our Featured Properties</h4>
               
            
                <div class="box-container">
            
             <!--Box 1-->
             <div class="box">
                <img src="..\images\p1.jpg" alt="">
                <h3>$23,999</h3>
                <div class="content">
                    <div class="text">
                        <h3>The Palace</h3>
                        <p>kolkata</p>
                    </div>
                    <div class="icon">
                        <i class='bx bx-bed'><span>5</span></i>
                        <i class='bx bx-bath'><span>2</span></i>
                    </div>
                </div>
            </div>
             <!--Box 2-->
             <div class="box">
                <img src="..\images\p2.jpg" alt="">
                <h3>$22,999</h3>
                <div class="content">
                    <div class="text">
                        <h3>The Palace</h3>
                        <p>NewTown</p>
                    </div>
                    <div class="icon">
                        <i class='bx bx-bed'><span>3</span></i>
                        <i class='bx bx-bath'><span>1</span></i>
                    </div>
                </div>
            </div>
             <!--Box 3-->
             <div class="box">
                <img src="..\images\p3.jpg" alt="">
                <h3>$24,999</h3>
                <div class="content">
                    <div class="text">
                        <h3>The Palace</h3>
                        <p>Delhi</p>
                    </div>
                    <div class="icon">
                        <i class='bx bx-bed'><span>4</span></i>
                        <i class='bx bx-bath'><span>2</span></i>
                    </div>
                </div>
            </div>
             <!--Box 4-->
             <div class="box">
                <img src="..\images\p4.jpg" alt="">
                <h3>$52,999</h3>
                <div class="content">
                    <div class="text">
                        <h3>The Palace</h3>
                        <p>Mumbai</p>
                    </div>
                    <div class="icon">
                        <i class='bx bx-bed'><span>5</span></i>
                        <i class='bx bx-bath'><span>3</span></i>
                    </div>
                </div>
            </div>
             <!--Box 5-->
             <div class="box">
                <img src="..\images\p5.jpg" alt="">
                <h3>$52,999</h3>
                <div class="content">
                    <div class="text">
                        <h3>The Palace</h3>
                        <p>Australia</p>
                    </div>
                    <div class="icon">
                        <i class='bx bx-bed'><span>3</span></i>
                        <i class='bx bx-bath'><span>1</span></i>
                    </div>
                </div>
            </div>
             <!--Box 6-->
             <div class="box">
                <img src="..\images\p6.jpg" alt="">
                <h3>$32,999</h3>
                <div class="content">
                    <div class="text">
                        <h3>The Palace</h3>
                        <p>Pune</p>
                    </div>
                    <div class="icon">
                        <i class='bx bx-bed'><span>6</span></i>
                        <i class='bx bx-bath'><span>2</span></i>
                    </div>
                </div>
            </div>
             <!--Box 7-->
             <div class="box">
                <img src="..\images\p7.jpg" alt="">
                <h3>$12,999</h3>
                <div class="content">
                    <div class="text">
                        <h3>The Palace</h3>
                        <p>Rubi</p>
                    </div>
                    <div class="icon">
                        <i class='bx bx-bed'><span>4</span></i>
                        <i class='bx bx-bath'><span>1</span></i>
                    </div>
                </div>
            </div>
             <!--Box 8-->
             <div class="box">
                <img src="..\images\p8.jpg" alt="">
                <h3>$32,999</h3>
                <div class="content">
                    <div class="text">
                        <h3>The Palace</h3>
                        <p>Howrah</p>
                    </div>
                    <div class="icon">
                        <i class='bx bx-bed'><span>5</span></i>
                        <i class='bx bx-bath'><span>3</span></i>
                    </div>
                </div>
            </div> 
            </div>
            </div> 
        </section>

        <!--News Letter-->
        <section class="newsletter container">
            <h2> Have Question In Mind? <br>Let Us Help You</h2>
            <form action="">
                <input type="email" name="" id="email-box" placeholder="Text Here" required>
              
            
                <input type="submit" value="Send" class="btn">
            </form>
        </section>
    </body>
    </html>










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
