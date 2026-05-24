<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.store.dao.ProductDAO" %>
<%@ page import="com.store.model.Purchase" %>
<%@ page import="com.store.model.Product" %>
<%@ page import="java.util.List" %>
<%
    ProductDAO productDAO = new ProductDAO();
    List<Purchase> purchases = productDAO.getAllPurchases();
    List<Product> products = productDAO.getAllProducts();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Purchases - General Store</title>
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
                <a href="${pageContext.request.contextPath}/sales.jsp">Sales</a>
                <a href="${pageContext.request.contextPath}/purchase.jsp" class="active">Purchases</a>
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
                <h2>Purchase Records</h2>
                <button onclick="showPurchaseModal()" class="btn btn-info">
                    <i class="fas fa-plus"></i> Record New Purchase
                </button>
            </div>
            
            <!-- Purchase Summary -->
            <div class="stats-container">
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-truck"></i></div>
                    <div class="stat-info">
                        <h3>Total Purchases</h3>
                        <p><%= purchases.size() %></p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-money-bill-wave"></i></div>
                    <div class="stat-info">
                        <h3>Total Expenses</h3>
                        <%
                            double totalExpenses = 0;
                            for(Purchase purchase : purchases) {
                                totalExpenses += purchase.getTotalAmount();
                            }
                        %>
                        <p>₹<%= String.format("%.2f", totalExpenses) %></p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-boxes"></i></div>
                    <div class="stat-info">
                        <h3>Items Purchased</h3>
                        <%
                            int totalItems = 0;
                            for(Purchase purchase : purchases) {
                                totalItems += purchase.getQuantity();
                            }
                        %>
                        <p><%= totalItems %></p>
                    </div>
                </div>
            </div>
            
            <!-- Purchases Table -->
            <div class="table-container">
                <table class="table">
                    <thead>
                        <tr>
                            <th>Purchase ID</th>
                            <th>Product</th>
                            <th>Category</th>
                            <th>Quantity</th>
                            <th>Cost per Unit</th>
                            <th>Total Amount</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for(Purchase purchase : purchases) { 
                            Product product = purchase.getProduct();
                            double costPerUnit = purchase.getTotalAmount() / purchase.getQuantity();
                        %>
                        <tr>
                            <td>#<%= purchase.getId() %></td>
                            <td><%= product.getName() %></td>
                            <td><%= product.getCategory() %></td>
                            <td><%= purchase.getQuantity() %></td>
                            <td>₹<%= String.format("%.2f", costPerUnit) %></td>
                            <td class="amount">₹<%= String.format("%.2f", purchase.getTotalAmount()) %></td>
                            <td><%= purchase.getPurchaseDate() %></td>
                        </tr>
                        <% } %>
                        <% if(purchases.isEmpty()) { %>
                        <tr>
                            <td colspan="7" class="no-data">No purchase records found</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
    
    <!-- Record Purchase Modal -->
    <div id="purchaseModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeModal('purchaseModal')">&times;</span>
            <h2>Record New Purchase</h2>
            <form action="${pageContext.request.contextPath}/product/purchase" method="POST" onsubmit="return validatePurchaseForm()">
                <div class="form-group">
                    <label>Select Product *</label>
                    <select name="productId" id="purchaseProductSelect" required onchange="updatePurchaseProductInfo()">
                        <option value="">Choose a product...</option>
                        <% for(Product product : products) { %>
                            <option value="<%= product.getId() %>" 
                                    data-price="<%= product.getPrice() %>">
                                <%= product.getName() %> (Current Stock: <%= product.getQuantity() %>)
                            </option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Current Stock</label>
                    <input type="text" id="currentStock" readonly>
                </div>
                <div class="form-group">
                    <label>Cost per Unit (₹) *</label>
                    <input type="number" name="costPrice" id="costPrice" placeholder="Enter cost price" step="0.01" min="0" required onkeyup="calculatePurchaseTotal()">
                </div>
                <div class="form-group">
                    <label>Quantity *</label>
                    <input type="number" name="quantity" id="purchaseQuantity" placeholder="Enter quantity" min="1" required onkeyup="calculatePurchaseTotal()">
                </div>
                <div class="form-group">
                    <label>Total Amount (₹)</label>
                    <input type="text" name="totalAmount" id="purchaseTotalAmount" readonly>
                </div>
                <button type="submit" class="btn btn-info btn-block">
                    <i class="fas fa-check"></i> Record Purchase
                </button>
            </form>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>