<%-- 
    Document   : Signup
    Created on : 12-Aug-2025, 5:40:41 pm
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html" charset="UTF-8">
        <link rel="stylesheet" href="assets/css/bootstrap.min.css">
        <title>Nisha Pharmacy-Sign up page</title>
        <style>
		
		.body{
			background-image:url('assets/images/banner-bg.jpg'); 
		}
		
        .form-container {
            max-width: 500px;
            margin:20vh auto auto auto;
            padding: 30px;
            border: 2px solid #ccc;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            background-color: #fdfdfd;
        }

        h1 {
            text-align: center;
            margin-bottom: 25px;
        }

        .btn {
            width: 100%;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-check {
            margin-top: 10px;
        }
    </style>
    </head>
    <body class="body">
   <div class="form-container">
        <h1>Sign-up Page</h1>
        <form action="SignupServlet" method="post">
          <div class="form-group">   
            <label for="">Name:</label>
            <input type="text" name="name" class="form-control" required>
          </div>  
           <div class="form-group">  
            <label for="">Email:</label>
            <input type="email" name="email" class="form-control" required>
           </div> 
           <div class="form-group">  
            <label for="">Password:</label>
            <input type="password" name="password" class="form-control"required>
           </div> 
           <div class="form-group"> 
            <button type="submit" class="btn btn-primary">Sign-up</button>
           </div> 
          <div class="form-group"> 
           <a href="Login.jsp" class="btn btn-secondary">Go to Login Page</a>
          </div>
        </form>
       
    </body>
</html>
