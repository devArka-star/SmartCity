<%-- 
    Document   : TravelPlaceKolkata
    Created on : 14 Jan, 2025, 3:09:36 AM
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
         <title>Kolkata Tourist Places</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        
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
  
  <style>
    body {
  font-family: sans-serif;
}

.container {
  width: 1000px; /* Adjust width as needed */
  margin: 0 auto;
}
.navbar{

width: 85%;

margin: auto;

padding: 35px 0;
  
display: flex;

align-items: center;

justify-content: space-between;

}

.navbar ul li
         {

       list-style: none;

       display: inline-block;

       margin: 0 20px;
       position: relative;

        }
        .navbar ul li a {
           
           text-decoration: none;
           
           color: #0d0d0d;
           
           text-transform: uppercase;
           
        }
           
        .navbar ul li::after{
           
           content: '';
           
           height: 3px;
           
           width: 0;
           
           background: #1e1f1f;
           
           position: absolute;
           
           left: 0;
           
           bottom: -10px;
           
           
           transition: 0.5s;
           
            } 
           
            .navbar ul li:hover::after{
           
            width: 100%;
           
            
        }
        .navbar h1{

font-size: 50px;
color: #3492fd;
        }
        
        .btn{
           padding: 8px 22px;
           background: #95cee5;
           color: var(--bg-color);
           border-radius: 5rem;
           text-decoration: none;
         margin-right: -25%;
         margin-left: -530px;
       }
       .btn:hover { 
           background: #3492fd;
           box-shadow: 1px 1px 10px 4px #2c834b;

       }
       .abc{
        margin-left: -550px;
       }

/* Header styles */
.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  
}

.logo{
       
       width: 120px; 
       cursor: pointer;
       margin-left: -30%;
   }
.rating {
  display: inline;
  align-items: center;
}
.rating-box{
    display: inline;
    align-items: center;
}
.laptop{
    display: flex;
    margin-top: 80px;
    justify-content: space-between;
}
.star {
  color: gold;
}

.rating-count {
  margin-left: 5px;
}

.location {
  font-size: 14px;
  color: #888;
  margin-bottom: 10px;
  margin-top: 5px;
}

.status {
  display: flex;
  align-items: center;
}

.write-review-btn {
  padding: 5px 10px;
  background-color: #333;
  color: #fff;
  border: none;
  border-radius: 3px;
  cursor: pointer;
}

/* Content container styles */
.content-container {
  display: flex;
}

.text-content {
  width: 50%;
  margin-right: 20px;
}

.image-container {
  width: 50%;
}

.image-container img {
  width: 100%;
  height: auto;
}

/* Content styles */
.reviews {
  margin-top: 10px;
}

.review {
  margin-bottom: 10px;
}

.date {
  font-size: 12px;
  color: #888;
}

/* Thumbnails styles */
.thumbnails {
  display: flex;
  justify-content: space-between;
  margin-top: 20px;
}

.thumbnails img {
  width: 150px;
  height: 100px;
  object-fit: cover;
}

/* Admission styles */
.admission {
  margin-top: 20px;
  padding: 15px;
}
.admission p{
    margin-top: 10px;
    margin-bottom: 10px;
}
.button {
  display: inline-block;
  padding: 10px 20px;
  background-color: #333;
  color: #fff;
  text-decoration: none;
  border-radius: 5px;
  margin-bottom: 50px;
}

/*footer */

*{
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}
.container{
   max-width: 1170px;
   margin: auto;
}
.row{
   display: flex;
   flex-wrap: wrap;
}

ul{
   list-style: none;
}
.footer{
   background-color: #24262b;
   padding: 70px 0;
}
.footer-col{
   width: 25%;
   padding: 0 15px;
}
.footer-col h4{

   font-size: 18px;
   color: #ffffff;
   text-transform: capitalize;
   margin-bottom: 30px;
   font-weight: 500;
   position: relative;
}
.footer-col h4::before{
   content: '';
   position: absolute;
   left: 0;
   bottom: -10px;
   background-color: #e91e63;
   height: 2px;
   box-sizing: border-box;
   width: 50px;
}
.footer-col ul li:not(:last-child){
   margin-bottom: 10px;
}

.footer-col ul li a{
   font-size: 16px;
   text-transform: capitalize;
   color: #ffffff;
   text-decoration: none;
   font-weight: 300;
   color: #bbbbbb;
   display: block;
   transition: all 0.3s ease;

}
.footer-col ul li a:hover{
   color: #ffffff;
   padding-left: 8px;
}
.footer-col .social-links a{
   display: inline-block;
   height: 30px;
   width: 30px;
   background-color: rgba(255,255,255,0.2);
   margin: 0 10px 10px 0;
   text-align: center;
   line-height: 40px;
   border-radius: 50%;
   color: #ffffff;
   transition: all 0.5s ease;
   padding: 7px;
}
.footer-col .social-link a:hover{
   color: #24262b;
   background-color: #ffffff;


}
  </style>
</head>
<body>

  <div class="container">
   

    <div class="navbar">

        <img src="..\images\SAVE_20240927_024610-removebg-preview.png" class="logo">
        <div class="abc">
            <h1>Smart City</h1>
        </div>
         
          <ul>
 
             <li><a href="#">Home</a></li>
 
             <li><a href="#">About</a></li>
 
              <li><a href="c:\Users\hp\Desktop\webpage\contactus.html">Contact</a></li>
 
              
           </ul>
             <!--log in button-->
           <a href="c:\Users\hp\Desktop\webpage\smart city\login.html" class="btn">Log Out <i class="fas fa-sign-out-alt"></i></a>
  
        </div>

    <div class="header">
      <h1>Kolkata Tourist Places</h1>
    </div>
    <div class="rating-box">
        
      <div class="rating">
        <span class="star">★</span>
        <span class="star">★</span>
        <span class="star">★</span>
        <span class="star">★</span>
        <span class="star">★</span>
        <span class="rating-count">4,708 reviews</span>
       
      </div>
      <div class="location">
        <span>#5 of 314 things to do in Kolkata (Calcutta)</span>
        <span>Speciality Victoria Memorial</span>
        <span>Indian Museums</span>
        <span>Science City</span>
        <span>Dakshineswar kali temple</span>
        <span>#5 of 314 things to do in Kolkata (Calcutta)</span>
        <span>Nicco Park</span>
         <span>Eco Park</span>
          <span>Alipore Zoo</span>
         <
        <span>Closed now</span>
        <span>10:00 AM - 6:00 PM</span>
      </div>
      
    </div>

    

    <div class="content-container">
      <div class="text-content">
        <h2>What people are saying</h2>
        <div class="reviews">
          <div class="review">
            <p>"Super Impressive tribute to Queen Victoria."</p>
            <span class="date">Dec 2024</span>
          </div>
          <div class="review">
            <p>"This is a fascinating place in the heart of Esplanade that showcases many archaeological artifacts, fossils, skeletal structures and dummies of pre historic animals as well as present ones."</p>
            <span class="date">Dec 2023</span>
          </div>
          <div class="review">
            <p>"Fantastic"</p>
            <span class="date">Dec 2023</span>
          </div>
        </div>
        <div class="edit-listing">
          <p>Suggest edits to improve what we show.</p>
          <p>Improve this listing</p>
        </div>
      </div>

      <div class="image-container">
        <img src="..\images\destination3.jpg" alt="Victoria Memorial Hall">
      </div>
    </div>

    <div class="thumbnails">
      <img src="..\images\1_gHx_YkInvMk9aKfvLBpf1Q.jpg" alt="Thumbnail 1">
      <img src="..\images\science-city-kolkata.jpg"alt="Thumbnail 2">
      <img src="..\images\destination1.jpg" alt="Thumbnail 3">
      <img src="..\images\download (2).jpg"alt="Thumbnail 4">
      <img src="..\images\download (1).jpg" alt="Thumbnail 5">
      <img src="..\images\alipore-zoo.png" alt="Thumbnail 6">
  
    </div>

    <div class="admission">
      <h2>See tickets</h2>
      <p>from ₹4,000.00</p>
     <a href="../Dynamic/payment.jsp?price=10000&place=kolkata" class="button">Continue</a>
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
