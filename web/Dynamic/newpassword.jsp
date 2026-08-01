<%-- 
    Document   : newpassword
    Created on : 15 Jan, 2025, 6:52:43 AM
    Author     : hp
--%>

<%@page import="java.sql.DriverManager"%>
<%@page import="oracle.jdbc.OraclePreparedStatement"%>
<%@page import="oracle.jdbc.OracleConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Reset Password</title>
    
    
    <style>
        
        body {
    font-family: sans-serif;
    background-color: #4285f4;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
}

.container {
    background-color: #fff;
    padding: 30px;
    border-radius: 5px;
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
    width: 20%;
}

h1 {
    text-align: center;
    margin-bottom: 20px;
}

.form-group {
    margin-bottom: 15px;
}

label {
    display: block;
    margin-bottom: 5px;
}

input[type="password"] {
    width: 80%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 3px;
}

.toggle-password {
    position: absolute;
    top: 50%;
    right: 10px;
    transform: translateY(-50%);
    cursor: pointer;
}

.password-length {
    color: #888;
    font-size: 12px;
}

button {
    background-color: #4285f4;
    color: #fff;
    border: none;
    padding: 10px 20px;
    border-radius: 3px;
    cursor: pointer;
}
    </style>
</head>
<body>
 <%!
            String vemail, vpass;
            OracleConnection oconn;
            OraclePreparedStatement ost;
            HttpSession sess;
          
            %>
            <%
            if(request.getParameter("bConfirm")!=null)
            {
                if(request.getParameter("tpass").equals(request.getParameter("cpass")))
                {
                   sess = request.getSession(false);
                   vpass = request.getParameter("tpass");
                   vemail = sess.getAttribute("sessemail").toString();
                   DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
                   oconn = (OracleConnection)DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:ORCL","SMART","STYLE");
                   ost =(OraclePreparedStatement) oconn.prepareStatement("UPDATE SIGNUP set UPASS=? and CUPASS=?  where UEMAIL=?");
                   ost.setString(1, vpass);
                   ost.setString(2, vemail);
                   int x = ost.executeUpdate();
                   ost.close();
                   oconn.close();
                   sess.invalidate();
                     %>
                    <script>
                    alert("Password reset successfully!!! You can now login using your new password");
                    alert("Redirecting for logging==>>");
                    location.href="http://localhost:8080/WebApplicationMinor/Dynamic/login.jsp";
                </script>
                <%  
                }
                else
                {
                       %> 
                       <h3 style="color:red">Password do not match!!!. Please try again!!!</h3>                 
                        <%
                }
            }
            else
            {
                   vemail = request.getParameter("email");
                   sess = request.getSession(true);
                   sess.setAttribute("sessemail", vemail);
                   %>
                   
                    <%
                   
            }   
            %>
    <div class="container">
        <h1>Reset Password</h1>
        <h3 style="color: blueviolet">
                   Enter a Strong Password.
                   </h3>
        <form action="http://localhost:8080/WebApplicationMinor/Newpassword" method="post">
            <div class="form-group">
                <label for="password">Create new Password:</label>
                
                <input type="password" id="password" name="pass" required>
                <span class="toggle-password"><i class="fas fa-eye"></i></span>
            </div>
            <div class="form-group">
                <label for="confirm-password">Confirm Password:</label>
                <input type="password" id="confirm-password" name="cpass" required>
                <span class="toggle-password"><i class="fas fa-eye"></i></span>
            </div>
            <p class="password-length">Use a Strong Password</p>
            <button type="submit" name="bconfirm" onclick="checkPassword()">Submit</button>
        </form>
    </div>

    <script src="https://kit.fontawesome.com/your-fontawesome-kit.js"></script>
    <script> 
    
    function checkPassword() {
    const password = document.getElementById('password').value;
    const confirmPassword = document.getElementById('confirm-password').value;

    if (password.length < 8) {
        alert('Use a Strong Password.');
        return;
    }

    if (password !== confirmPassword) {
        alert('Passwords do not match.');
        return;
    }

    // If both conditions are met, you can proceed with password reset logic here
    alert('Passwords match! Proceed with password reset.');
}

// Toggle password visibility
const togglePassword = document.querySelectorAll('.toggle-password');

togglePassword.forEach(function (element) {
    element.addEventListener('click', function () {
        const type = this.previousElementSibling.type;
        this.previousElementSibling.type = type === 'password' ? 'text' : 'password';
        this.classList.toggle('fa-eye-slash');
    });
});
    
    </script>
</body>
</html>
