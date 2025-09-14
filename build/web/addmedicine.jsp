<%-- 
    Document   : addmedicine
    Created on : 13-Aug-2025, 6:20:18 pm
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add medicine</title>
        


    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@100;200;300;400;500;600;700;800;900&display=swap" rel="stylesheet">


    <!-- Bootstrap core CSS -->
    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">


    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-lugx-gaming.css">
    <link rel="stylesheet" href="assets/css/owl.css">
    <link rel="stylesheet" href="assets/css/animate.css">
    <link rel="stylesheet"href="https://unpkg.com/swiper@7/swiper-bundle.min.css"/>



   <%
    String msg = request.getParameter("msg");
    if ("success".equals(msg)) {
%>
<script>
    alert("Medicine added successfully!");
</script>
<%
    } else if ("error".equals(msg)) {
%>
<script>
    alert("Error adding medicine. Please try again.");
</script>
<%
    }
%>
        <style>
        h1 {
            text-align: center;
            margin-bottom: 25px;
        }
        </style>
    </head>
    <body>
     <div class="container mt-5">
        <h1>Add-Medicine page</h1>
        <form action="AddMedicineServlet" method="post">
          <div class="form-group">   
            <label for="">Medicine Name:</label>
            <input type="text" name="medicineName" class="form-control" required>
          </div>  
           <div class="form-group">  
            <label for="">Rate:</label>
            <input type="number" step="0.01" name="rate" class="form-control" required>
           </div> 
           <div class="form-group">  
            <label for="">Quantity:</label>
            <input type="number" name="quantity" class="form-control"required>
           </div> 
            <div class="form-group">  
            <label for="">Stock:</label>
            <input type="number" name="stock" class="form-control"required>
           </div>
            <div class="form-group">  
            <label for="">Manufacture Date:</label>
            <input type="date" name="manufactureDate" class="form-control"required>
           </div> 
            <div class="form-group">  
            <label for="">Expiry Date:</label>
            <input type="date" name="expiryDate" class="form-control"required>
            </div><br> 
           <div class="form-group"> 
            <button type="submit" class="btn btn-success">Add-Medicine</button>
           </div><br> 
            
          <div class="form-group"> 
                <a href="medicineinventory.jsp" class="btn btn-secondary">Back</a>
           </div> 
         </form>
        
        <footer>
    <div class="container">
      <div class="col-lg-12">
        <p>Copyright Â© 2048 LUGX Gaming Company. All rights reserved. &nbsp;&nbsp; <a rel="nofollow" href="https://templatemo.com" target="_blank">Design: TemplateMo</a></p>
      </div>
    </div>
  </footer>

       
    </body>
</html>
