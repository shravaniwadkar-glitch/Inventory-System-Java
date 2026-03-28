<html>
<head>
<title>Inventory System</title>

<style>
body {
    background-color: #f0f6ff;
    font-family: Arial;
}

/* CENTER FORM */
.form-box {
    width: 320px;
    margin: 100px auto;
    padding: 25px;
    background: white;
    border: 2px solid #007BFF;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
}

/* INPUTS */
input {
    width: 90%;
    padding: 10px;
    margin: 8px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

/* BUTTON */
button {
    background-color: #007BFF;
    color: white;
    border: none;
    padding: 10px;
    width: 95%;
    margin-top: 10px;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background-color: #0056b3;
}

/* VIEW BUTTON */
.view-btn {
    margin-top: 15px;
    background-color: #28a745;
}
</style>

</head>

<body>

<div class="form-box">

<h2>Add Product</h2>

<form action="ProductServlet" method="post">

    <!-- IMPORTANT -->
    <input type="hidden" name="action" value="add">

    <input type="text" name="id" placeholder="Product ID" required>
    
    <!-- NAME CHANGED -->
    <input type="text" name="name" placeholder="Product Name" required>
    
    <input type="text" name="quantity" placeholder="Quantity" required>
    
    <input type="text" name="price" placeholder="Price per unit" required>

    <button type="submit">Add Product</button>
</form>

<!-- VIEW PAGE BUTTON -->
<a href="view.jsp">
    <button class="view-btn">View Product List</button>
</a>

</div>

</body>
</html>