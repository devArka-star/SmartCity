<%-- 
    Document   : OTP
    Created on : 15 Jan, 2025, 6:28:16 AM
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
   
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <title>OTP Verification</title>
    <style>
        
        @import url('https://fonts.googleopis.com/css2?family=Poppins:wght@300;700&display=swap');

*{
    box-sizing: border-box;
}
h1{
    margin: 0;
}
body{
    font-size: 'Poppins',sans-serif;
    padding: 0;
    margin: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    background-image: url("../images/photo_2024-11-09_01-11-23.jpg");
    background-size: cover;
    height: 100vh;
}

.otp-card{
    text-align: center;
    justify-content: center;
    background-color: rgb(214, 224, 237);
    border-radius: 20px;
    padding: 3rem;
    box-shadow: 0 10px 40px -20px black;
    
}

.otp-card-inputs{
    margin: 30px 0;
    display: grid;
    gap: 30px;
    justify-content: center;
    grid-template-columns: repeat(5,auto);

}

.otp-card-inputs input{
    width: 250px;
    height: 50px;
    font-size: 35px;
    text-align: center;
    border-radius: 20px;
    border: 1px solid black;
    margin-left:100px;
}

.otp-card-inputs input:focus{
    outline: 2px solid blueviolet;
    border-color: transparent;
}

.otp-card button{
    background-color: blueviolet;
    border: none;
    display: flex;
    margin-left:150px;
    padding: 15px 50px;
    font-size: 18px;
    color: white;
    border-radius: 20px;
    cursor: pointer;
    margin-top:15px;
    }

.otp-card button:hover{
    opacity: .9;
}

.otp-card button[disabled] {
    opacity: .6;
    cursor: default;
}
        
    </style>
    <script>
            function funClose()
            {
                if(window.parent) if(confirm("Closing window......") === true)  window.parent.window.close();    
                else if(confirm("Closing window......") === true) window.close();   
              }
         </script>  
</head>
<body>
    <%!
            String vname, votp, vemail;
            %>
        <%
            HttpSession sess = request.getSession(false);
            try
{
            if(sess!=null) 
            {
                votp = sess.getAttribute("otp").toString();
                vemail = sess.getAttribute("email").toString();
            }
}
catch(Exception ex)
{
                %>
                <script>
                    alert("Session was not created!!!");
                    alert("Redirecting for logging==>>");
                    location.href="http://localhost:8080/WebApplicationMinor/Dynamic/newpassword.jsp";
                </script>
                <%  
}
            if(request.getParameter("bVerify")!=null)
            {
                if(request.getParameter("tbOTP").equals(votp))
                {
                %>
                <script>
                    alert("OTP verified successfully!!!");
                    alert("Redirecting to Add New Password !!!");
                    
                    location.href="http://localhost:8080/WebApplicationMinor/Dynamic/newpassword.jsp";
                </script>
                <%
                }
                else
                {
                       %> 
                       <h3 style="color:red">Wrong OTP. Please try again!!!</h3>                 
                        <%
                }
            }
            else
            {
                   %>
                   
                  
                    <%
            }   
            %> 
    <div class="otp-card">
        <h1>OTP Verification</h1>
        <p>Code has been send to *****@gmail.com</p>
         <h3 style="color: blueviolet">
                   Welcome <%=vname%> . 
                   Your Registered email is <%=vemail%>. Check your inbox .
                  
            
                   </h3>
        <div class="otp-card-inputs">
            <form action="http://localhost:8080/WebApplicationMinor/Dynamic/OTP.jsp" method="post">
            <input type="text" id="otp"  name="tbOTP" maxlenth="4" autofocus>
            <script>
  document.getElementById("otp").addEventListener("input", function() {
    if (this.value.length > 4) { 
      this.value = this.value.slice( 4); // Truncate input to 50 characters
    }
  });
  </script>
<!--            <input type="text" name="tbOTP"maxlenth="1">
            <input type="text" name="tbOTP"maxlenth="1">
            <input type="text" name="tbOTP"maxlenth="1">-->
            <button type="submit" name="bVerify"  >Verify</button> 
            </form>
        </div>
        <p>Didn't get the otp <a href="#">Resend</a></p>
         
    </div>
   
</body>
</html>
