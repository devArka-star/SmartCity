<%-- 
    Document   : forgotPassword
    Created on : 19 Dec, 2024, 8:52:13 PM
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width,initial-scale=1.0">
        <title>Forget Password Page</title>
        <!--Link to css-->
        <link rel="stylesheet" href="../style/forgot.css">
    </head>
    <body>
        <div class="wrapper">
            <div class="container">

                <div class="title-section">
                    <h2 class="title">Forget Your Password</h2>
                    <p class="para">Enter Your mail send link your mail please cheack and verify if your mail before account create you have a link inbox.Click link & your New Password</p>
                </div>
                <form action="http://localhost:8080/WebApplicationMinor/Forgetpassword" method="post" class="from">
                    <div class="input-group">
                        <label for="" class="label-title">Enter Your Email</label>
                        <input type="email" name="email" placeholder="Enter your registered email">
                        <span class="icon">&#9993;</span>
                    </div>
                    <div class="reminder">
                        <label for="remember">
                            <input type="checkbox" id="remember">
                            <p>Remember</p>
                        </label>
                    </div>

                    <div class="input-group">
                        <button class="submit-btn" type="submit" >Send Reset Email</button> 
                    </div>

                <div class="login">
                    <p>Don't have an acount? <a href="login.html">Log In </a></p>
                </div>
                </form>
            </div>
        </div>
    </body>    
