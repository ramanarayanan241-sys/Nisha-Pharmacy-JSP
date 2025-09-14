<%-- 
    Document   : Login
    Created on : 12-Aug-2025, 7:09:10 pm
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
       <link rel="stylesheet" href="assets/css/bootstrap.min.css">
    <title>Login - Nisha Pharmacy</title>
    <script>
        window.onload = function() {
            <% if ("success".equals(request.getParameter("signup"))) { %>
                alert("Registered successfully! Welcome <%= request.getParameter("name") %> to Nisha Pharmacy.");
            <% } %>
        }
    </script>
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

        h2 {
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
    <h2>Login</h2>
    <form action="LoginServlet" method="post">
      <div class="form-group">
         <label for="">Gmail:</label>
         <input type="email" name="email" class="form-control" required>
     </div>  
      <div class="form-group"> 
        <label for="">Password:</label>  
        <input type="password" name="password" class="form-control" required>
     </div>
        <input type="submit" value="Login" class="btn btn-primary">
    </form>
       </div>
</body>
</html>
