<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Waste Pickup Form</title>
  <link rel="stylesheet" href="..\style\pickup.css">
  
  <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">

  <link rel="stylesheet" type="text/css" href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css">

 <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
<body>
    <div class="title">
         <h1>Waste Disposal</h1>
         <h5>Fill out the form below to disposal off tour waste.</h5>
    </div>
  <div class="form-container">
    
    <div class="image-container">
      <img src="..\images\360_F_573577614_3xNASp9y2eCUSXstGdXf9sKlW3ZYVyUr.jpg" alt="Waste Image">
    </div>
      <form method="post" action="http://localhost:8080/WebApplicationMinor/GarbagecollectionServlet1">
      <label>Name:</label>
      <input type="text" name="name" id="" placeholder="Enter your name">

      <label>Contact:</label>
      <input type="tel" name="contact" id="" placeholder="Enter your contact number">

      <label>Community:</label>
      <select name="community" id="" >
        <option value="household">Household</option>
        <option value="Office">Office building</option>
        <option value="Hospital">Hospital</option>
        <option value="Manufacturing">Manufacturing plants</option>
        <option value="building">GOV building</option>
        </select>

      <label>Waste Type:</label>
      <select name="wastetype" id="" >
        <option value="Plastic">Plastic</option>
        <option value="Metal">Metal</option>
        <option value="Glass">Glass</option>
        <option value="organic">Organic</option>
        <option value="Paper">Paper</option>
        </select>

      <label>Quantity:</label>
      <input type="number" name="quantity" id=""  placeholder="Enter quantity">

      <label>Address:</label>
      <input type="text" name="address" id="" placeholder="Enter your address">

      <button type="submit" value="submit" >SUBMIT</button>
    </form>
  </div>
  

    
</body>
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
</html>