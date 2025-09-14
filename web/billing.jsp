<%-- 
    Document   : billing
    Created on : 15-Aug-2025, 11:10:00 am
    Author     : hp
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Billing</title>
<link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">


    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-lugx-gaming.css">
    <link rel="stylesheet" href="assets/css/owl.css">
    <link rel="stylesheet" href="assets/css/animate.css">
    <link rel="stylesheet"href="https://unpkg.com/swiper@7/swiper-bundle.min.css"/>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
$(document).ready(function () {
    // Fetch medicine details
    $("#medicineId").on("change keyup", function () {
        var medId = $(this).val().trim();
        if (medId !== "") {
            $.ajax({
                url: "GetMedicineDetailsServlet",
                type: "GET",
                data: { medicineId: medId },
                dataType: "json",
                success: function (data) {
                    if (data && data.medicineName) {
                        $("#medicineName").val(data.medicineName);
                        $("#rate").val(data.rate);
                        $("#mfgDate").val(data.mfgDate);
                        $("#expiryDate").val(data.expiryDate);
                    } else {
                        $("#medicineName").val("");
                        $("#rate").val("");
                        $("#mfgDate").val("");
                        $("#expiryDate").val("");
                    }
                }
            });
        }
    });

    // Collect table data before form submit
    $("form").on("submit", function () {
        let billItems = [];
        $("#billTable tbody tr").each(function () {
            let row = {
                medicineId: $(this).find("td:eq(0)").text(),
                medicineName: $(this).find("td:eq(1)").text(),
                quantity: $(this).find("td:eq(2)").text(),
                rate: $(this).find("td:eq(3)").text(),
                mfgDate: $(this).find("td:eq(4)").text(),
                expiryDate: $(this).find("td:eq(5)").text()
            };
            billItems.push(row);
        });
        $("#billData").val(JSON.stringify(billItems));
    });
});

// Add medicine to table
function addToTable() {
    var medicineId = $("#medicineId").val();
    var medicineName = $("#medicineName").val();
    var quantity = $("#quantity").val();
    var rate = $("#rate").val();
    var mfgDate = $("#mfgDate").val();
    var expiryDate = $("#expiryDate").val();

    if (medicineId && medicineName && quantity && rate) {
        var row = "<tr>" +
            "<td>" + medicineId + "</td>" +
            "<td>" + medicineName + "</td>" +
            "<td>" + quantity + "</td>" +
            "<td>" + rate + "</td>" +
            "<td>" + mfgDate + "</td>" +
            "<td>" + expiryDate + "</td>" +
            "</tr>";
        $("#billTable tbody").append(row);

        // Clear fields for next entry
        $("#medicineId, #medicineName, #quantity, #rate, #mfgDate, #expiryDate").val("");
    } else {
        alert("Please fill all medicine details");
    }
}
</script>

 <style>
        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
        </style>
</head>
<body>
<h2>Billing Page</h2>
<div class="container mt-5">
<form action="GenerateBillServlet" method="post">
   <div class="form-group">
    <label>Customer Name:</label>
    <input type="text" name="customerName" class="form-control" required><br><br>
   </div>
    
   <div class="form-group">
    <label>Medicine ID:</label>
    <input type="text" id="medicineId" name="medicineId" class="form-control"><br><br>
   </div>  

   <div class="form-group">
    <label>Medicine Name:</label>
    <input type="text" id="medicineName" name="medicineName" class="form-control" readonly><br><br>
   </div> 

   <div class="form-group">
    <label>Rate:</label>
    <input type="text" id="rate" name="rate" class="form-control" readonly><br><br>
   </div>
    
    
   <div class="form-group">
    <label>Quantity:</label>
    <input type="number" id="quantity" name="quantity" min="1" class="form-control"><br><br>
   </div>
    
  <div class="form-group">  
    <label>Manufacture Date:</label>
    <input type="text" id="mfgDate" name="mfgDate" class="form-control" readonly><br><br>
   </div>
    
  <div class="form-group">  
    <label>Expiry Date:</label>
    <input type="text" id="expiryDate" name="expiryDate" class="form-control" sreadonly><br><br>
  </div>
  
  <div class="form-group">   
    <button type="button" onclick="addToTable()" class="btn btn-info">Add Medicine</button>
  </div>
    
    
    <h3  class="mt-4">Bill Items</h3>
    <table border="1" id="billTable"  class="table table-bordered">
        <thead>
            <tr>
                <th>Medicine ID</th>
                <th>Medicine Name</th>
                <th>Quantity</th>
                <th>Rate</th>
                <th>Mfg Date</th>
                <th>Expiry Date</th>
            </tr>
        </thead>
        <tbody></tbody>
    </table><br>

    <!-- Hidden field for table data -->
    <input type="hidden" name="billData" id="billData">

   <div class="form-group text-center">
    <button type="submit"  class="btn btn-success">Generate Bill</button>
   </div> 
    
    <a href="billingprocess.jsp" class="btn btn-secondary ml-2">Back</a>
</form>
</div>
 <footer>
    <div class="container">
      <div class="col-lg-12">
        <p>Copyright Â© 2048 LUGX Gaming Company. All rights reserved. &nbsp;&nbsp; <a rel="nofollow" href="https://templatemo.com" target="_blank">Design: TemplateMo</a></p>
      </div>
    </div>
  </footer>    
</body>
</html>