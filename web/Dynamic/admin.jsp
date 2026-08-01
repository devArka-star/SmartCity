
<%-- 
    Document   : kashmirtour
    Created on : 13 Jan, 2025, 11:46:12 PM
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashbord</title>
<link rel="stylesheet" href="style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />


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

<style>
    
    body {
  font-family: sans-serif;
  margin: 0;
}

header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: #292b2c;
  color: #fff;
  padding: 15px;
}

.logo img {
  width: 100px;
}
.abc{
        margin-left: -250px;
        font-size: 10px;
        margin-top: 15px;
       }
nav ul {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
}
nav ul h1{
    align-items: center;
    justify-content: center;
    font-size: 40px;
    margin-left: 180px;
}
 .btn{
           padding: 8px 22px;
           background: #e18235;
           color: var(--bg-color);
           border-radius: 5rem;
           text-decoration: none;
           margin-right: 20px;
           
       }
       .btn:hover { 
           background: #3492fd;
           box-shadow: 1px 1px 10px 4px #2c834b;

       }
        
nav li {
  margin-right: 20px;
}

nav a {
  color: #fff;
  text-decoration: none;
}

.user {
  display: flex;
  align-items: center;
}

.user img {
  width: 40px;
  border-radius: 50%;
  margin-right: 10px;
}

main {
  padding: 20px;
}

h5 {
  margin-bottom: 30px;
  align-items: center;
  justify-content: center;
  margin-left: 45%;
  font-size: 30px;
}
    
    .wrapper{
        font-family: 'raleway';
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        background: #fafafa;
    }
    .wrapper h1{
        font-size: 3rem;
        margin: 25px 0;
        text-align: center;
        font-weight: 600;
        
    }
   
       .body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
      }
      
      .container-box {
        display: flex;
        column-gap: 20%;
        margin: 20px;
        border-radius: 5px;
        margin: 50px 10px;
        width: 1000px;
        row-gap: 30px;;
      }
      
      .waste-disposal {
        text-align: center;
        
        padding: 20px;
      }
      .waste-recycle{
        text-align: center;
        
        padding: 20px;
      }
      
      .waste-disposal img {
        width: 200px;
        height: auto;
        margin-bottom: 10px;
      }
      .waste-recycle img{
        width: 200px;
        height: 200px;
        margin-bottom: 10px;
      }
      
      .content-box{
        display: flex;
        justify-content: space-between;
        flex-wrap: wrap;
        width: 1500px;
        margin-top: 20px;
        justify-content: center;
        align-items: center;
        margin-bottom: 30px;
        column-gap: 30px;
    }
    .card{
      
        height: 150px;
        width: 220px;
        padding: 50px;
        border-radius: 20px;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        
  
        background: #fff;
        margin: 20px 10px;
        box-shadow: 0px 15px 20px rgba(0,0,0,0.2);
        transition: 0.3s;
    }
    .card i{
        margin: 20px;
        color: #2e7e1a;
    }
    .card h2{
        margin-bottom: 12px;
        font-weight: 100;
        text-align: center;
    }
    main p{
      align-items: center;
        justify-content: center;
        margin-left: 35%;  
    }
    p{
        align-items: center;
        justify-content: center;
        margin-left: 40%;
    }
    
 
    
</style>

</head>
<body>

<header>
  <div class="logo">
    <img src="..\images\SAVE_20240927_024610-removebg-preview.png" alt=""> 
  </div>
    <div class="abc">
            <h1>Smart City</h1>
            
        </div>
         
  <nav>
    <ul>
        <h1>Admin Panel</h1>
    </ul>
  </nav>
  <div class="user">
            <button class="btn" onclick="location.href='http://localhost:8080/WebApplicationMinor/pages/addAdmin.html'" >Add Admin <i class="fa-solid fa-plus"></i></button>
            </form>
       <!--log in button-->
            <form action="http://localhost:8080/WebApplicationMinor/LogoutServlet" method=""><button class="btn">Log Out <i class="fas fa-sign-out-alt"></i></button>
            </form>
    <img src="../profilePic/<%=p%>" >
    <span><%=n%><small><br>Admin</br></small>
    </span>
  </div>
</header>

<main>
  <h5>Dashboard</h5>
  <p>Welcome To Admin Panel What Would You Want To do Today?</p>

  <div class="stats">
     <div class="content-box">
              <div class="card" type="button" onclick="location.href='http://localhost:8080/WebApplicationMinor/Dynamic/tabdisplay.jsp'">
                 <i class="fa-solid fa-user fa-3x"></i>
                  <h2>View User</h2>
             </div>
                
               <div class="card" type="button" onclick="location.href='http://localhost:8080/WebApplicationMinor/Dynamic/product.jsp'">
                  <i class="fa-solid fa-cart-plus fa-3x"></i>
                  <h2>Add Product</h2>
              </div>
              <div class="card"  type="button" onclick="location.href='http://localhost:8080/WebApplicationMinor/Dynamic/deleteproduct.jsp'">
                 <i class="fa-solid fa-trash fa-3x"></i>
                  <h2>Delete Product</h2>
              </div>

              
              <div class="card"  type="button" onclick="location.href='http://localhost:8080/WebApplicationMinor/Dynamic/servicesrequestoption.jsp'">
                 <i class="fa-solid fa-eye fa-3x"></i>
                  <h2>Service Request</h2>
              </div>
         
      </div>
  </div>
</main>
   
</body>

</html>