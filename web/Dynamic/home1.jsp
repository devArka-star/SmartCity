<%-- 
    Document   : home1
    Created on : 18 Dec, 2024, 4:15:28 PM
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
         <title>Smart City</title>

      <link rel="stylesheet" href="..\style\home.css">
      <!-- Look of this document is driven by a CSS referenced by an href attribute. See http://www.w3.org/TR/xml-stylesheet/ -->
      <link rel="StyleSheet" type="text/css" href="http://DESKTOP-K1QEKM4:8082/resource/file%3A/C%3A/Users/hp/Documents/NetBeansProjects/WebApplicationMinor/web/webpage/Styles1.css" media="screen" >
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
      <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
       <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/fontawesome.min.css" integrity="sha512-v8QQ0YQ3H4K6Ic3PJkym91KoeNT5S3PnDKvqnwqFD1oiqIl653crGZplPdU5KKtHjO0QKcQ2aUlQZYjHczkmGw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
      <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css"/>
      <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Sharp" rel="stylesheet">
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
     
      <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.2/css/all.min.css"></script>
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
       <div class="right-section">
            <div class="nav">
                
                
                
                
               <div class="profile">
                    <div class="info">
                        <p>Hey, <b><%=n%> </b></p>
                        <small class="text-muted">Welcome</small>
                    </div>
                    <div class="user">
                        <img src="../profilePic/<%=p%>" >
                        
                    </div>
                </div>

            </div>

                        <style>
                          /*
To change this license header, choose License Headers in Project Properties.
To change this template file, choose Tools | Templates
and open the template in the editor.
*/
/* 
    Created on : 5 Nov, 2024, 1:23:46 PM
    Author     : hp
*/
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap');



*{
    margin: 0;
   padding: 0;
   font-family:sans-serif;
   } 

   
   .banner {
   
   width: 100%;
   
   height: 130vh;
   
   background-size: cover;
   
      background-position: center;

    }
    .background video{
        position: absolute;
        z-index: -2;
        margin-bottom: 50%;
        
    }
    .back-video{
        width: 100%;
        height: 80vh;
        position: absolute;
        right: 0;
        bottom: 0;
        top: 60px;
        z-index: -1;
        
        
    }
    @media (min-aspect-ratio:16/9){
        .back-video{
            width: 100%;
            height: auto;
        }
    }
    @media (max-aspect-ratio:16/9){
        .back-video{
            width: auto;
            height: 90%;
        }
    }

    .navbar{

       width: 85%;
       
       margin: auto;
       
       padding: 35px 0;
         
       display: flex;
       
       align-items: center;
       
       justify-content: space-between;
       margin-top: -50px;
       
    }
       
   .logo{
       
       width: 120px; 
       cursor: pointer;
       margin-left: -70px;
   }
   .navbar ul{
       margin-right: -70px;
   }
         .navbar ul li{

       list-style: none;

       display: inline-block;

       margin: 0 20px;
       position: relative;

        }
        .navbar ul li a {
           
           text-decoration: none;
           
           color: #fff;
           
           text-transform: uppercase;
           
           
        }
           
        .navbar ul li::after{
           
           content: '';
           
           height: 3px;
           
           width: 0;
           
           background: #e7edec;
           
           position: absolute;
           
           left: 0;
           
           bottom: -10px;
           
           
           transition: 0.5s;
           
            } 
           
            .navbar ul li:hover::after{
           
            width: 100%;
           
            
        }
        
        .btn{
           padding: 8px 22px;
           background: #95cee5;
           color: var(--bg-color);
           border-radius: 5rem;
           text-decoration: none;
           margin-right: -50px;
           
       }
       .btn:hover { 
           background: #3492fd;
           box-shadow: 1px 1px 10px 4px #2c834b;

       }
        
        .navbar h1{

           font-size: 70px;
       
           margin-top: 80px;
           width: 50%;
           position: relative;
           top: 50%;
           transform: translatey(-50%);
           color: #ede3e3;
           margin-left: -80px;
           }

.content {

width: 100%;
position: absolute;
top: 77%;
transform: translateY(-50%);

text-align: center;

color: #ede3e3;
}

.content p{

   

   margin-top: 550px;
  }
  .Services{
      margin-top: -50px;
  }
.Services .box-container{
   display: grid;
   grid-template-columns: repeat(auto-fit, minmax(10rem,1fr));
   gap: 1.5rem;

}
.Services h1{
   text-align: center;
   margin-top: 10px;
   font-size: 2.5rem;
   color: var(--black);
   line-height: 1.5;
}
.Services h1:hover{
   color: #56ce43;
   
   
   
}
.Services a{
   display: flex;
  text-align: center;
  justify-content: center; 
  
}
.Services .box-container .box{
   padding: 2rem 1rem;
   text-align: center;
   background: var(--main-color);
   cursor: pointer;
}
.Services .box-container .box{
   background: var(--black);
}

.Services .box-container .box img{
   height: 4rem;
   border-radius: 50%;
}
.Services .box-container .box img:hover{
   background: #3492fd;
   box-shadow: 1px 1px 10px 4px #2c834b;
}
.Services .box-container .box h3{
   color: var(--white);
   font-size: 1rem;
   padding-top: 1rem;
   
}
.Services .box-container .box h5{
   text-align: center;
   text-wrap: balance;
   margin-bottom: 10px;
   margin-top: 10px;
   border: 2px dashed blue;
   padding: 10px;
   display: inline-block;
   line-height:1.5;
}
/*feedback */
.customer{
   margin-left: 43%;
   margin-bottom: 30px;
}
.customer button{
      font-size: 1rem;
      background-color: #007bff;
      color: #fff;
      border: none;
      padding: 10px 20px;
      border-radius: 5px;
      cursor: pointer;
      align-items: center;
      justify-content: center;
      
    
}
.customer button:hover{
   background-color: #30a834;
   box-shadow: 1px 1px 10px 4px #2c834b;

}
/*feedback end  */

/*review */

.review h1{
   text-align: center;
   margin-top: 80px;
   margin-bottom: 40px;
   font-size: 2rem;
   
}
.review h1:hover{
   color: brown;
}
.review .review-slider{
   border: 1px solid;
   padding: 1rem;
}
.wrapper{
   display: flex;
   column-gap: 10px;
   margin-left: 25px;
   margin-top: 20px;
}
.review .review-slider .boxs{
   border: 1px solid red;
   background: #fff;
   border-radius: .5rem;
   text-align: center;
   padding: 3rem 2rem;
   outline-offset: -1rem;
   outline: #3492fd;
   box-shadow: #dda54b;
   transition: 2s linear;
   height: 310px;
    width: 350px;
    margin-bottom: 30px;
    
}
.review .review-slider .boxs:hover{
   box-shadow: 1px 1px 10px 4px #2c7e83;
}
.review .review-slider .boxs img{
   height: 4rem;
   width: 4rem;
   border-radius: 50%;
}
.review .review-slider .boxs p{
   padding: 1rem 0;
   line-height: 1.8;
   
   

}
.review .review-slider .boxs h6{
   padding-bottom: .5rem 0;
   line-height: 1.8;
}
.review .review-slider .boxs .stars i{
    color: orange;
    font-size: 1rem;
}
/*review end */

/*darkmode*/

.right-section{
    margin-top: 1.4rem;
}

.right-section .nav{
    display: flex;
    justify-content: end;
    gap: 2rem;
}

.right-section .nav button{
    display: none;
}

.right-section .dark-mode{
    background-color: var(--color-light);
    display: flex;
    justify-content: space-between;
    align-items: center;
    height: 1.6rem;
    width: 4.2rem;
    cursor: pointer;
    border-radius: var(--border-radius-1);
}

.right-section .dark-mode span{
    font-size: 1.2rem;
    width: 50%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
}

.right-section .dark-mode span.active{
    background-color: var(--color-primary);
    color: white;
    border-radius: var(--border-radius-1);
}

.right-section .nav .profile{
    display: flex;
    gap: 2rem;
    text-align: right;
}

.right-section .nav .profile .profile-photo{
    width: 2.8rem;
    height: 2.8rem;
    border-radius: 50%;
    overflow: hidden;
    margin-right: 10px;
    margin-bottom: 5px;
    margin-top: -10px;
     width: 40px;
  border-radius: 50%;
  margin-right: 10px;
}

.right-section .user-profile{
    display: flex;
    justify-content: center;
    text-align: center;
    margin-top: 1rem;
    background-color: var(--color-white);
    padding: var(--card-padding);
    border-radius: var(--card-border-radius);
    box-shadow: var(--box-shadow);
    cursor: pointer;
    transition: all 0.3s ease;
}

.right-section .user-profile:hover{
    box-shadow: none;
}

.right-section .user-profile img{
    width: 11rem;
    height: auto;
    margin-bottom: 0.8rem;
    border-radius: 50%;
}


.right-section .user-profile h2{
    margin-bottom: 0.2rem;
}

.right-section .reminders{
    margin-top: 2rem;
}

.right-section .reminders .header{
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 0.8rem;
}

.right-section .reminders .header span{
    padding: 10px;
    box-shadow: var(--box-shadow);
    background-color: var(--color-white);
    border-radius: 50%;
}

.right-section .reminders .notification{
    background-color: var(--color-white);
    display: flex;
    align-items: center;
    gap: 1rem;
    margin-bottom: 0.7rem;
    padding: 1.4rem var(--card-padding);
    border-radius: var(--border-radius-2);
    box-shadow: var(--box-shadow);
    cursor: pointer;
    transition: all 0.3s ease;
}

.right-section .reminders .notification:hover{
    box-shadow: none;
}

.right-section .reminders .notification .content{
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin: 0;
    width: 100%;
}

.right-section .reminders .notification .icon{
    padding: 0.6rem;
    color: var(--color-white);
    background-color: var(--color-success);
    border-radius: 20%;
    display: flex;
}

.right-section .reminders .notification.deactive .icon{
    background-color: var(--color-danger);
}

.right-section .reminders .add-reminder{
    background-color: var(--color-white);
    border: 2px dashed var(--color-primary);
    color: var(--color-primary);
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
}

.right-section .reminders .add-reminder:hover{
    background-color: var(--color-primary);
    color: white;
}

.right-section .reminders .add-reminder div{
    display: flex;
    align-items: center;
    gap: 0.6rem;
}
.user {
  display: flex;
  align-items: center;
}

.user img {
  width: 45px;
  border-radius: 50%;
  margin-right: 15px;
   margin-bottom: 5px;
    margin-top: -20px;
}
/*darkmode end*/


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

.footer-col .social-link a:hover{
   color: #24262b;
   background-color: #ffffff;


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
   padding: -10px;
} 
                            
                        </style>
 
 </head>
 <header>
      
   <div class="banner">
       <div class="background">
           <video autoplay loop muted plays-inline class="back-video">
               <source src="..\images\video.mp4" type="video/mp4">
           </video>
       </div>

      
      <div class="navbar">
          
            <img src="..\images\SAVE_20240927_024610-removebg-preview.png" class="logo">
               <h1>Smart City</h1>
                  <ul>
                     <li><a href="#..\pages\home1.html">Home</a></li>

                        <li><a href="#">About</a></li>

                      <li><a href="..\pages\contactus.html">Contact</a></li>
                  </ul>
            <!--log in button-->
            <form action="http://localhost:8080/WebApplicationMinor/LogoutServlet" method=""><button class="btn">Log Out <i class="fas fa-sign-out-alt"></i></button>
            </form>
       </div>
    
        <div class="content">
        
        
            <p>National Smart Cities Mission is an urban renewal and retrofitting program by the Government  with the mission to develop smart cities across the country, making them citizen friendly and sustainable.</p>
    
       </div>   
   </div>

 </header>
 
  
     <!--services start-->
     <section class="Services">

     <h1 class="heading-title">Our Services</h1>
     <a>Welcome to the city of tomorrow, where smart solutions create a better quality of life.</a>
  
     <div class="box-container">

      <div class="box">
      <a href="..\Dynamic\citytravel.jsp"> <img src="..\images\travel.jpg"></a>
          <h3>City Tour Guide</h3>
          <h5>Travel is the only thing you buy that makes you richer.To explore the city you may hire a local tour guide in Kolkata. </h5>
     </div>

     <div class="box">
      <a href="..\Dynamic\garbagecollection.jsp"> <img src="..\images\download.jpeg"></a>
          <h3>Waste Management</h3>
          <h5>Reducing waste will ot only protect the environment but will also save on cost or reduce expenses for disposal.Do it now</h5>
     </div>
    
     <div class="box">
      <a href="..\Dynamic\cityfacility.jsp"> <img src= "..\images\industrial-building-gear-logo-icon-vector.jpg"> </a>
        <h3>City facility</h3>
        <h5>Find top facility services in your city,you can make a smart city like a smart citizen.You will get facility directly from Government. </h5>
         
       </div>

      <div class="box">
      <a href="..\Dynamic\homerent.jsp"> <img src="..\images\WhatsApp Image 2024-09-26 at 02.54.31_77b136fc.jpg"></a>
          <h3>Flat Rent</h3>
          <h5>Are you looking for a new Flat ? Here's to a new house,new adventure,new memories.Don't wait to buy real esate,buy now</h5>
     </div>

     <div class="box">
      <a href="..\Dynamic\carRental.jsp"> <img src="..\images\WhatsApp Image 2024-09-26 at 02.54.30_e7e6a10c.jpg"></a>
          <h3>Car Rental</h3>
          <h5>you need a vihcles for transport ? And Discover your city at your own way with a self-drive car rental.Rent with flair</h5>
     </div>
     
         <div class="box">
          <a href="..\pages\sos6.html"> <img src="..\images\WhatsApp Image 2024-09-26 at 02.55.36_ad3e8962.jpg"></a>
          <h3>Emergency SOS</h3>
          <h5>Get help during an Emergency.use Emergency SOS to call for help, alert your contacts & record videos.</h5>
      </div>
    
      </div>

      </section>
      <!--services end-->

     <!--feedback-->
     <div class="customer">
      <button type="button" onclick="location.href='http://localhost:8080/WebApplicationMinor/pages/feedback.html'"> Send your feedback <i class="fa-solid fa-paper-plane"></i></button>
     </div>
      <!--feedback end-->

      <!--review-->
     <section class="review" id="review">
      <h1 class="heading"> customer's Review</h1>

      <div class="review-slider">
        <div class="wrapper">
          <div class="boxs">
            <img src="..\images\images (3).jpeg">
            <p>This WEBSITE allows me to developed my society. The interface is easy to navigate and I find everything I need quickly.</p>
            <h6>Ritam Banerjee</h6>
            <div class="stars">
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
            </div>
          </div>
          <div class="boxs">
            <img src="..\images\1Tony-Bodway-225x300-225x300-1.webp">
            <p>This WEBSITE allows me to developed my city. The interface is easy to navigate and I find everything I need quickly.</p>
            <h6>Mohon Ray</h6>
            <div class="stars">
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star-half"></i>
            </div>
          </div>
          <div class="boxs">
            <img src="..\images\images (2).jpeg">
            <p>This WEBSITE allows me to developed my city. The interface is easy to navigate and I find everything I need quickly.</p>
            <h6>Aeumina dutta</h6>
            <div class="stars">
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
            </div>
          </div>
          <div class="boxs">
            <img src="..\images\images (1).jpeg">
            <p>This WEBSITE allows me to developed my society. The interface is easy to navigate and I find everything I need quickly.</p>
            <h6>Anurudhra pathak</h6>
            <div class="stars">
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star"></i>
              <i class="fa-solid fa-star-half"></i>
              
            </div>
          </div>
        </div>
      </div>
      

     </section>
      <!--review end-->
       <script src="darkmodejavascript.js"></script>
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
