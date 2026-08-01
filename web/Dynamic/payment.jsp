<!DOCTYPE html>
<html>
<head>
<title>Payment Page</title>
<%!
          String n,p,pid;
          String price,place;
          
      %>
      <%  
            HttpSession ses = request.getSession(false);
             price=request.getParameter("price");
              place=request.getParameter("place");
                
             
                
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
<style>
body {
  font-family: sans-serif;
}
hi{
    align-items: center;
    justify-content: center;
    margin-right: 40%;
}
form {
  width: 500px;
  margin: 0 auto;
  padding: 20px;
  border: 1px solid #ccc;
  border-radius: 5px;
}

label {
  display: block;
  margin-bottom: 5px;
}

input[type="text"],
input[type="email"],
input[type="number"] {
  width: 100%;
  padding: 10px;
  margin-bottom: 15px;
  border: 1px solid #ccc;
  border-radius: 3px;
}

button {
  background-color: #4CAF50;
  color: white;
  padding: 10px 20px;
  border: none;
  border-radius: 3px;
  cursor: pointer;
}

button:hover {
  background-color: #3e8e41;
}

.payment-button {
  margin-top: 20px;
  text-align: center;
}
.input-box img {
    height: 50px;
    margin-top: .05px;
    filter: drop-shadow(0 0 .3px #000);
}
.column .input-box{
    margin: 15px 0;
}
.input-box span {
    display: block;
    margin-bottom: 10px;
}
</style>
</head>
<body>

<form>
    <h1>Payment Form</h1>
    <div class="input-box">
                        <span> Cards Accepted :</span>
                        <img src="..\images\photo_2024-11-03_23-26-59.jpg"alt="">                       
                    </div>
    
     <label for="cardNumber">Card Number:</label>
  <input type="number" id="cardNumber" name="cardNumber" required>
  <script>
  document.getElementById("cardNumber").addEventListener("input", function() {
    if (this.value.length > 16) { 
      this.value = this.value.slice(0, 16); // Truncate input to 50 characters
    }
  });
  </script>

  <label for="expiryDate">Expiry Month:</label>
  <input type="number" id="expiryDate" name="expDate" required>
   <script>
  document.getElementById("expiryDate").addEventListener("input", function() {
    if (this.value.length > 2) { 
      this.value = this.value.slice(1, 2); // Truncate input to 50 characters
    }
  });
  </script>
  
  <label for="year">Expiry.Year</label>
  <input type="number" id="expyear" name="expyear" required>
   <script>
  document.getElementById("expyear").addEventListener("input", function() {
    if (this.value.length > 4) { 
      this.value = this.value.slice(1, 4); // Truncate input to 50 characters
    }
  });
  </script>
  
  <label for="name">Card Holder Name</label>
  <input type="text" id="name" name="name" required>

  

 

  

  
</form>

<div class="payment-button">
    <a href="http://localhost:8080/WebApplicationMinor/Payment?pid=<%=pid%>&place=<%=place%>&price=<%=price%>"><button id="payNowButton">Pay Now</button></a>
</div>

<script>
  document.getElementById("payNowButton").addEventListener("click", function() {
    // Validate form data here (e.g., check for empty fields)

    // Simulate payment processing (replace with actual payment gateway integration)
    alert("Payment Processing!"); 
  });
</script>

</body>
</html>