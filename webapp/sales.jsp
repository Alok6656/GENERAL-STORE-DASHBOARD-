<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.store.dao.ProductDAO" %>
<%@ page import="com.store.model.Sales" %>
<%@ page import="com.store.model.Product" %>
<%@ page import="java.util.List" %>
<%
    ProductDAO productDAO = new ProductDAO();
    List<Sales> sales = productDAO.getAllSales();
    List<Product> products = productDAO.getAllProducts();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sales - General Store</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1><i class="fas fa-store"></i> General Store Dashboard</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/dashboard.jsp">Dashboard</a>
                <a href="${pageContext.request.contextPath}/products.jsp">Products</a>
                <a href="${pageContext.request.contextPath}/sales.jsp" class="active">Sales</a>
                <a href="${pageContext.request.contextPath}/purchase.jsp">Purchases</a>
            </nav>
        </header>
        
        <main>
            <!-- Alert Messages -->
            <% if(session.getAttribute("message") != null) { %>
                <div class="alert alert-<%= session.getAttribute("messageType") %>">
                    <i class="fas fa-info-circle"></i>
                    <%= session.getAttribute("message") %>
                    <span class="close-alert" onclick="this.parentElement.style.display='none'">&times;</span>
                </div>
                <%
                    session.removeAttribute("message");
                    session.removeAttribute("messageType");
                %>
            <% } %>
            
            <div class="page-header">
                <h2>Sales Records</h2>
                <button onclick="showSaleModal()" class="btn btn-success">
                    <i class="fas fa-plus"></i> Record New Sale
                </button>
            </div>
            
            <!-- Sales Summary -->
            <div class="stats-container">
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-shopping-cart"></i></div>
                    <div class="stat-info">
                        <h3>Total Sales</h3>
                        <p><%= sales.size() %></p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-rupee-sign"></i></div>
                    <div class="stat-info">
                        <h3>Total Revenue</h3>
                        <%
                            double totalRevenue = 0;
                            for(Sales sale : sales) {
                                totalRevenue += sale.getTotalAmount();
                            }
                        %>
                        <p>₹<%= String.format("%.2f", totalRevenue) %></p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-boxes"></i></div>
                    <div class="stat-info">
                        <h3>Items Sold</h3>
                        <%
                            int totalItems = 0;
                            for(Sales sale : sales) {
                                totalItems += sale.getQuantity();
                            }
                        %>
                        <p><%= totalItems %></p>
                    </div>
                </div>
            </div>
            
            <!-- Sales Table -->
            <div class="table-container">
                <table class="table">
                    <thead>
                        <tr>
                            <th>Sale ID</th>
                            <th>Product</th>
                            <th>Category</th>
                            <th>Quantity</th>
                            <th>Unit Price</th>
                            <th>Total Amount</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for(Sales sale : sales) { 
                            Product product = sale.getProduct();
                        %>
                        <tr>
                            <td>#<%= sale.getId() %></td>
                            <td><%= product.getName() %></td>
                            <td><%= product.getCategory() %></td>
                            <td><%= sale.getQuantity() %></td>
                            <td>₹<%= String.format("%.2f", product.getPrice()) %></td>
                            <td class="amount">₹<%= String.format("%.2f", sale.getTotalAmount()) %></td>
                            <td><%= sale.getSaleDate() %></td>
                        </tr>
                        <% } %>
                        <% if(sales.isEmpty()) { %>
                        <tr>
                            <td colspan="7" class="no-data">No sales records found</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
    
    <!-- Record Sale Modal -->
    <div id="saleModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeModal('saleModal')">&times;</span>
            <h2>Record New Sale</h2>
            <form action="${pageContext.request.contextPath}/product/sale" method="POST" onsubmit="return validateSaleForm()">
                <div class="form-group">
                    <label>Select Product *</label>
                    <select name="productId" id="productSelect" required onchange="updateProductInfo()">
                        <option value="">Choose a product...</option>
                        <% for(Product product : products) { %>
                            <option value="<%= product.getId() %>" 
                                    data-price="<%= product.getPrice() %>" 
                                    data-stock="<%= product.getQuantity() %>">
                                <%= product.getName() %> (Stock: <%= product.getQuantity() %>)
                            </option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Available Stock</label>
                    <input type="text" id="availableStock" readonly>
                </div>
                <div class="form-group">
                    <label>Price per Unit (₹)</label>
                    <input type="text" id="unitPrice" readonly>
                </div>
                <div class="form-group">
                    <label>Quantity *</label>
                    <input type="number" name="quantity" id="quantity" placeholder="Enter quantity" min="1" required onkeyup="calculateSaleTotal()">
                </div>
                <div class="form-group">
                    <label>Total Amount (₹)</label>
                    <input type="text" name="totalAmount" id="totalAmount" readonly>
                </div>
                <button type="submit" class="btn btn-success btn-block">
                    <i class="fas fa-check"></i> Record Sale
                </button>
            </form>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>