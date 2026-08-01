<%-- 
    Document   : login
    Created on : 22 Nov, 2024, 10:43:07 PM
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-compatible" content="IE=edge">
        <meta name="viewport" content+"width=device-width,initial-scale=1.0">
        <title>Log In</title>
        <!--Link to css-->
        
        <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
        <!--Box Icons-->
            <link rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/boxicons@latest/css/boxicons.min.css">
    
    
            <style>
                 /* Log In */
 img {
  width: 100%;
}
body{
  color: var(--text-color);
}
section{
  padding: 4.5rem 0 3rem;
}
.container{
  max-width: 1068px;
  margin-left: auto;
  margin-right: auto;
}
header{
  display: block;
  width: 100%;
  background: fixed;
  top: 0;
  left: 0;
  z-index: 100;
}
.nav{
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 20px 35px;
}
.logo{
  width: 100px;
  display: inline-block;
  position: relative;
  margin-right: auto;
  right: 20%;
}

.logo .bx{
  font-size: 24x;
  color: var(--main-color);
}
.navbar{
  display: flex;
}
.navbar a{
  padding: 8px 17px;
  color:var(--text-color);
  font-size: 1rem;
  text-transform: uppercase;
  font-weight: 500;
}
.navbar a:hover {
  color: var(--main-color);
}
#menu-icon{
  font-size: 24px;
  cursor: pointer;
display: none;
}
#menu{
  display: none;
}
.btn{
  padding: 8px 22px;
  background: var(--main-color);
  color: var(--bg-color);
  border-radius: 5rem;
  
}
.btn:hover { 
  background: #3492fd;
}
.container .btn{
  background-color: #2288ff;
 } 

 @import url('https://fonts.googleapis.com/css?family=Poppins:wght@100;200;300;400;500;600;700& display=swap');
*{
font-family: 'Poppins', sans-serif;

margin:0; padding:0;

box-sizing: border-box;

outline: none; border:none;

text-decoration: none;

text-transform: capitalize;

transition: 2s linear;
}
.container{
    padding: 15px 9%;
    padding-bottom: 30px;
}
.container .heading{
    text-align: center;
    padding-bottom: 50px;
    color: #010c1a;
    text-shadow: 0 5px 10px rgba(0,0,0,2);
}
.container .box-container{
    display: grid;
    grid-template-columns: repeat(auto-fit,minmax(200px,1fr));
    gap: 15px;
}
.container .box-container .box{
    box-shadow: 0 5px 10px rgba(0,0,0,2);
    border-radius: 5px;
    background: #c9d9eb;
    text-align: center;
    padding: 30px 20px;
}
.container .box-container .box:hover {
    transform: translateY(-10px);
    transition: 0.5s;
}
.container .box-container .box img{
    border-radius: 1rem;
    height: 130px;
    object-fit: cover;
    object-position: center;
}
.container .box-container .box h3{
    font-size: 1rem;
    font-weight: 600;
    float: right;
}
.box-container .box .content{
    display: flex;
    justify-content: space-between;
    margin-top: 2rem;
}
.box-container .box .content .text h3{
    font-weight: 500;
}
.box-container .box .content .text p{
    font-size: 0.8rem;
}
.box-container .box .content .icon{
    display: flex;
    align-items: center;
    column-gap: 1rem;
}
.box-container .box .content .icon .bx{
    display: flex;
    align-items: center;
    font-size: 18px;
}
.box-container .box .content .icon .span{
    font-size: 12px;
    font-weight: 500;
    margin-left: 4px;
}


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
     height: 35px;
     width: 30px;
     background-color: rgba(255,255,255,0.2);
     margin: 0 10px 10px 0;
     text-align: center;
     line-height: 40px;
     border-radius: 50%;
     color: #ffffff;
     transition: all 0.5s ease;
     
  }
  .footer-col .social-link a:hover{
     color: #24262b;
     background-color: #ffffff;
  
  
  }


  /* Log In */
  .login {
    display: grid;
    grid-template-columns: 0.4fr 1fr;
    align-items: center;
    min-height: 100vh;
    margin-top: -4rem;
  }
  .login-container {
    display: flex;
    flex-direction: column;
    row-gap: 1rem;
    width: 150%;
    margin-right: 20%;

  }
  .login-image{
      margin-left: 20%;
      width: 100%;
  }
  .login-container h2{
    font-size: 1.4rem;
  

  }
  .login-container p{
    font-size: 0.9rem;
    margin-bottom: 5%;
  }
  .login-container form{
    display: flex;
    flex-direction: column;
  }
  .login-container form span{
    font-size: 0.9rem;
    color: #8a8a8a;
    margin-bottom: 4px;
  }
  .login-container form input {
    border: 1px solid #8a8a8a;
    outline: none;
    padding: 10px;
    margin-bottom: 1rem;
    background: var(--bg-color);
    
  }
  .login-container form .buttom{
    outline: none;
    border: none;
    background:#077bff;
    color: var(--bg-color);
    font-size: 0.85rem;
    font-weight: 500;
  }
  .login-container form .buttom:hover {
    background: #3492fd;
  }
  .login-container form a{
    font-size: 0.9rem;
    text-align: right;
    padding-top: 15px;
  }
  .login-container .btn{
    border-radius: 0;
    text-align: center;
  }
  .login-container form select{
      width: 100%;
      padding: 10px 15px;
      font-size: 17px;
      background: #fff;
      margin-bottom: 15px;
      color: #8a8a8a;
      border: solid 1px #8a8a8a;
  }
  .login-container form label{
     color: #8a8a8a; 
     font-size: 0.9rem;
  }
  
  
  
  /* making responsive */
  @media (max-width: 1080px) {
    .container{
        margin-left: 1rem;
        margin-right: 1rem;
    }
  }
  @media (max-width: 880px) {
    section { 
        padding: 4rem 0 3rem;
    }
    .properties-container{
        grid-template-columns: repeat(auto-fit,minmax(200px,auto));
        gap: 1rem;
        padding: 0 10px;
    }
  }

            </style>
    
    
    </head>
    <body>
        <!--Navbar-->
        <header>
            <div class="nav container">
                <!--Logo-->
                <a href="index.html" class="logo"><img src="..\images\SAVE_20240927_024610-removebg-preview.png"></i></a>
               
                    <!-- Log In Button -->
                     <a href="..\pages\sign-up.html" class="btn">sign up</a>
            </div>

        </header>
        <!--Log In-->
        <div class="login container">
            <div class="login-container">
                <h2>Login To Continue</h2>
                <p>Log In With Your Data That You Entered  Your Registration</p>
                <!--Log In Form-->
                <form method="post" action="http://localhost:8080/WebApplicationMinor/LoginServlet">
                  
                    <span>Enter Your Email Address</span>
                    <input style="text-transform:lowercase" type="email" name="email" id="" placeholder="Enter Your Register Email" required>
                    <span>Enter Your Password</span>
                    <input type="password" name="password" id="" placeholder="Enter Your Password" required>
                    
                    <label for="role">Role:</label>
                    <select id="usertype" name="usertype" required>
                              <option value="user">User</option>
                          <option value="admin">Admin</option>
                    </select>
                    <input type="submit" value="Log In" class="buttom">
                    <a href="../Dynamic/forgotPassword.jsp">Forget Password?</a>
                </form>
                <a href="..\pages\sign-up.html" class="btn">Sign Up Now</a>
            </div>
            <!--log in image-->
            <div class="login-image">
                <img src="..\images\log1.jpg" alt="">
            </div>
        </div>
    
   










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
      
      </footer>
    </body>
</html>