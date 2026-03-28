<%@ page import="java.util.*,dao.ProductDAO,model.Product" %>

<%
ProductDAO dao = new ProductDAO();

String search = request.getParameter("search");
List<Product> list;

if (search != null && !search.isEmpty()) {
    list = dao.searchProduct(search);
} else {
    list = dao.getAllProducts();
}
%>

<html>
<head>
<title>View Products</title>

<style>
body { background:#f0f6ff; font-family:Arial; }

.container {
    width:70%;
    margin:50px auto;
}

input { padding:8px; }

button {
    background:blue;
    color:white;
    border:none;
    padding:8px;
    cursor:pointer;
}

table {
    width:100%;
    border-collapse:collapse;
    background:white;
}

th {
    background:blue;
    color:white;
}

td, th {
    padding:10px;
    border:1px solid #ccc;
}

.low { color:red; font-weight:bold; }

</style>

</head>

<body>

<div class="container">

<h2>Product List</h2>

<!-- 🔍 SEARCH -->
<form method="get">
<input name="search" placeholder="Search product">
<button>Search</button>
</form>

<br>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Qty</th>
<th>Price</th>
<th>Total</th>
<th>Actions</th>
</tr>

<% for(Product p : list) { %>
<tr>

<td><%= p.getId() %></td>
<td><%= p.getName() %></td>

<td class="<%= p.getQuantity() < 5 ? "low" : "" %>">
<%= p.getQuantity() %>
<% if(p.getQuantity() < 5) { %> (Low!) <% } %>
</td>

<td><%= p.getPrice() %></td>
<td><%= p.getQuantity() * p.getPrice() %></td>

<td>

<!-- DELETE -->
<form action="ProductServlet" method="post" style="display:inline;">
<input type="hidden" name="action" value="delete">
<input type="hidden" name="id" value="<%= p.getId() %>">
<button>Delete</button>
</form>

<!-- UPDATE -->
<form action="ProductServlet" method="post" style="display:inline;">
<input type="hidden" name="action" value="update">
<input type="hidden" name="id" value="<%= p.getId() %>">
<input name="quantity" placeholder="Qty" style="width:60px;">
<button>Update</button>
</form>

</td>

</tr>
<% } %>

</table>

<br>

<!-- 🔙 BACK BUTTON -->
<a href="index.jsp">
<button>Back</button>
</a>

</div>

</body>
</html>