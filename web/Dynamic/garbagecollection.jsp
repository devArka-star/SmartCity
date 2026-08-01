<%-- 
    Document   : garbagecollection
    Created on : 10 Jan, 2025, 1:35:07 AM
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
   <title>garbage collection</title>

      <link rel="stylesheet" href="..\style\garbage.css">
    
      <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">

      <link rel="stylesheet" type="text/css" href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css">

     <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
 
  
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
         
               <%  
}
    %>
  
     
  </head>

 <header>

    <div class="banner">

        <div class="navbar">
   
          <img src="..\images\SAVE_20240927_024610-removebg-preview.png" class="logo">
            
            <ul>
   
               <li><a href="#">Home</a></li>
   
               <li><a href="#">About</a></li>
   
               <li><a href="#">Services</a></li>
   
               <li><a href="#">Contact</a></li>
   
             </ul>
    
               <!--log in button-->
            <form action="http://localhost:8080/WebApplicationMinor/LogoutServlet" method=""><button class="btn">Log Out <i class="fas fa-sign-out-alt"></i></button>
            </form>
          </div>
       
            
   
    </header>
        <body>
            <div class="wrapper">

                <h1>Our Services</h1>
                <h6>Waste management is a term that refers to all of the various actions taken and plans created to manage waste, from composting or recycling existing waste to minimizing the production of waste in the first place. </h6>
    
            <div class="container-box">
              <div class="waste-disposal">
                <h2>WASTE DISPOSAL</h2>
                <a href="..\Dynamic\formTwo.jsp"><img src="..\images\images (2).jpg" alt="Waste Bin"></a>
                <p>When client is Waste Generators who are within a particular type of community (Household, Offices etc). Once a certain they have specified amount of waste, they can list it on the website.</p>
              </div>
              <div class="waste-recycle">
                <h2>WASTE RECYCLE</h2>
                <a href="..\pages\pickupform.html"><img src="..\images\images (3).jpg" alt="Recyclable Items"></a>
                <p>When client is Waste Collector who are people who want to collect waste and want to use that waste for their own use. They include the companies and organizations who require those waste products as raw materials for their products. </p>
              </div>
            </div>
            </div>
             
            <div class="content-box">
              <div class="card">
                <i class="fa-brands fa-envira fa-2x"></i>
                  <h2>Corporate Services</h2>
                  <p>All of your waste management is performed safely and responsibly.landfill,incineration,recycling,and composting.</p>
                  
              </div>

              <div class="card">
                <i class="fa-solid fa-droplet fa-2x"></i>
                  <h2>Working Method</h2>
                  <p>The waste is collected from users and delivered to relevant companies according to the selected constraints.</p>
                  

              </div>

              <div class="card">
                <i class="fa-solid fa-arrows-spin fa-2x"></i>
                  <h2>Circular Economy</h2>
                  <p>Instead of dumping of waste to another area, reducing the overall waste generated and avoid pollution.</p>

              </div>
        </div>
         </div>

          </body>

          <!--footer section start-->

<footer>

  <footer class="footer">
  <div class="container">
   <div class="row">
       <div class="footer-col">
         <h4>Company</h4>
         <ul>
          <li><a href="c:\Users\hp\Desktop\webpage\home1.html">home</a></li>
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
          <li><a href="c:\Users\hp\Desktop\webpage\contactus.html">Contact</a></li>

        </ul>
      </div>
      <div class="footer-col">
        <h4>Contacts</h4>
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
</footer>
</html>